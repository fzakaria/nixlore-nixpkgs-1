From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow specifying specialArgs from nixos-rebuild?
Date: Sat, 27 Jul 2024 10:38:38 +0000
Message-ID: <323717.c2254109433@nixpkgs.nixlore.dev>
In-Reply-To: <323717@nixpkgs.nixlore.dev>
References: <323717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323717#issuecomment-2254109433
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I tried a few different approaches:

- #323720 
- Specifying variables via a file in the Nix search path
- Parametrized modules (i.e. returning a module from a function)

The last two seem to work OK, but not without their own disadvantages. For the last one, there is the small inconvenience of having to ensure that all modules have the `_file` property, but it does seem like the least clunky approach without any `nixpkgs` patches. I still don't know how kosher this idea is, considering the stern warning from NixOS developers elsewhere, but, fingers crossed.

To distill what I think is missing - I don't think we necessarily need a mechanism to pass arguments from the command line, but really perhaps just a way to pass the *output* of `eval-config.nix` to `nixos-rebuild`, which is currently not possible. That would still allow specifying variables declaratively in a way that makes them accessible to all modules without compromising on being able to use constructs like `if`. Another way could be some way to declare "constants" in modules, which cannot be overridden by other modules, but on the other hand can be used in `if` and attribute set lookups.

Not that I still think we need them, but I still don't understand the exact grounds of the objection against the proposal to add `nixos-rebuild` arguments. They don't seem any less "reproducible" than using `-I` / `NIX_PATH` to specify different `nixpkgs` or `nixos-config` or any other search path entries, or `--override-input`, or `builtins.getEnv`, or any other way to affect the evaluation. In the end, it will still result in a specific derivation whose instantiation will be as reproducible as always for the same inputs; the proposed arguments just being one more thing on this long list of inputs.

> > * Perhaps improving NixOS module options is possible, e.g. by using fixpoint evaluation to avoid the infinite recursion problem?
> 
> What do you believe `lib.evalModules` does in the first place?

One way it could be different that could help in this area is if it were more optimistic when dealing with infinite recursion situations. From what I understand, right now, infinite recursion occurs because a setting's value is attempted to be resolved before all modules are evaluated, and that in turn occurs when attempting to evaluate a module. A potential improvement would be to assume that any attempt to evaluate a module which requires the value of a setting would not affect said setting, i.e. `other.config` does not occur inside the `if` branches of `some.config = if other.config then ... else ...`. This can be verified mechanically by applying the configuration values in the `if` and re-evaluating; if the `if` statement is paradoxical, it should then lead to a "true" infinite recursion.
