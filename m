From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: pkgs.nixos
Date: Mon, 04 Dec 2023 11:52:50 +0000
Message-ID: <270294.c1838478328@nixpkgs.nixlore.dev>
In-Reply-To: <270294@nixpkgs.nixlore.dev>
References: <270294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270294#issuecomment-1838478328
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's why I suggested `builders` instead, but that I've only hallucinated into "existence"...
It think it would make sense though, to move some builders there, although it'd be in competition with "builder sets"(?) such as `dockerTools`, `writers` and `formats`. The latter of which is not even clearly a builder set.

The poor little function already has a history of being pulled in multiple direction, making it a weird mishmash of interfaces.
1. Original idea: NixOS can be framed as a function from all the other options to the `system.build` option, which is a sort of return value. :heavy_check_mark: implemented. More requirements follow.
2. It should be more general and return the values of all options :heavy_check_mark: implemented
3. It should return something as general as nixos/eval-config. :heavy_check_mark: implemented
4. It should be as general as nixos/eval-config. :x: not implemented
5. It should not just be a function, but a facade for `nixos/lib` except with `pkgs` pre-applied :question: good? bad?
6. It should be a builder :question: how?

Being a builder would entail returning a derivation. A new one for NixOS could return `system.build.toplevel`, which is usually, but not always the root of the system's derivation DAG. It could then be extended to make all other options accessible, and the interface should separate `modules`(`module`?) and `specialArgs`, but not have any of the legacy arguments that merely forward to option-based counterparts, such as `system` (which is implied by the Nixpkgs context anyway). Furthermore, it should make the `nixpkgs.*` options read-only, like `node.pkgs` does in the NixOS VM test framework. This is what a Nixpkgs flavored NixOS builder would have to look like.
To add generality, we could add one or more `passthru` attributes to toplevel, either in toplevel itself, or in the builder. Ideally this is the returned `configuration` object (simplistically: `nixosDrv.configuration._type == "configuration"`, and `configuration.config.system.build.toplevel.configuration = configuration`).
We could probably use `lib.lazyDerivation` to defer NixOS checks until _instantiation_ (`outPath`, `drvPath`), making this entrypoint into NixOS just as efficient as the general one.

Going to back to the list of requirements, my **conclusion** is that `pkgs.nixos` is both weird and too limited. To document it, you'd have to take this essay, remove the suggestions and explain all the consequences and workarounds. Instead, we can have documentation like this, and avoid trapping people into code they'll probably have to migrate away from anyway.

Now concretely, what am I proposing?

(And apologies to anyone who finds this while it doesn't exist yet, or after the design has changed, although I find that unlikely, having spent way too much thought on these interfaces. Famous last words.)

--------

### `pkgs.builders.nixos`

Invoke NixOS with the current Nixpkgs as its `pkgs`, and return the buildable configuration as a package, plus all the options.

Type: `{ modules; specialArgs; } -> Package // { configuration }`

Note: the `nixpkgs.*` options will not be writable by the configuration, instead forcing NixOS to use this Nixpkgs, including any overlays and other configuration.

#### Parameters

- `modules`: The configuration as a list of module system modules.
   Example: `modules = [ ./configuration.nix ];`
   Example: 
   ```nix
   modules = [
     {
       fileSystems."/".device = "/dev/sda";
       boot.loader.grub.enable = false;
     }
   ];
   ```
- `specialArgs`: A set of module arguments, providing external context, which can not be modified by the modules, but can be used for `imports`.

#### Return value

The `toplevel` derivation, also known as `config.system.build.toplevel`. as well as its `configuration` attribute that allows any option to be read from the configuration.

#### Laws

```nix
configuration.config.system.build.toplevel.configuration = configuration
```

Note the use of `=`, meaning identical by construction - not just equal. (EDIT: maybe I should tone this down, as don't have this capability yet in the module system. See #260778 for loosely related thought, although that may defeat laziness compared to a `configuration` value aka `evalModules` return value)


-----

Returning again to the list of requirements:

1. The `system.build` idea was flawed. Instead we double down on `toplevel`, which is usually the desired attribute from `system.build` anyway. The other attributes are still accessible through `configuration`. :heavy_check_mark: 
2. `pkg.configuration.config` :heavy_check_mark: 
3. `pkg.configuration` :heavy_check_mark: 
4. Both `modules` and `specialArgs` :heavy_check_mark: 
5. `nixos/lib` is unrelated. Such an interface facade can be done separately. :x: but really just out of scope.
6. It behaves like a proper builder now.

And finally the requirements now satisfied, that I didn't number
- No more custom interface amalgamations, except for the `configuration` passthru, but that could be a general feature of `toplevel` anyway! => Easy to document => Easier to understand


Final thought: variations could be made to facilitate returning e.g. images, selecting different options to return as The Package. `{ modules; specialArgs; getPackage ? config: config.system.build.toplevel; }` (and, implementation detail, `outputs ? ["out"]` because `lazyDerivation` needs to know, when it's not the usual toplevel).
This is like doing `let it = builders.nixos args; in it.configuration.config.system.build.toplevel.vmImage // { inherit (it) configuration; }`, but without the hassle; for those few who have an image based workflow.
