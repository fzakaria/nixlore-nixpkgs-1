From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clps2c-compiler: init at 1.0.1
Date: Sun, 08 Sep 2024 21:23:16 +0000
Message-ID: <339716.rc1749362752@nixpkgs.nixlore.dev>
In-Reply-To: <339716.rc1745230544@nixpkgs.nixlore.dev>
References: <339716@nixpkgs.nixlore.dev> <339716.rc1745230544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339716#discussion_r1749362752
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
> @@ -42,7 +42,11 @@ dotnetConfigureHook() {
>          if [[ -n "${keepNugetConfig-}" ]]; then
>              # If we're keeping the existing configs, we'll add _nix everywhere,
>              # in case sources are cleared.
> -            dotnet nuget add source "$nugetSource" -n _nix --configfile "$config"
> +            if grep -q "$nugetSource" "$config"; then

It's technically not strictly necessary for building the final package, but the `fetch-deps` script breaks without it:

```
jasper@VIRTUE:~/repos/nixpkgs$ nix-build -A clps2c-compiler.passthru.fetch-deps
these 4 derivations will be built:
  /nix/store/w6ys796l78fvwiz07afrwjvswiyn2as0-nuget-to-nix.sh.drv
# ...
/nix/store/yxiwf39m7m1v8g51q1g769hy6yyqb06x-CLPS2C-Compiler-1.0.1-fetch-deps
jasper@VIRTUE:~/repos/nixpkgs$ ./result
Running phase: createNugetDirs
The template "NuGet Config" was created successfully.

Processing post-creation actions...


Package source with Name: _nix added successfully.
Running phase: unpackPhase
unpacking source archive /nix/store/vpzlad5blm0vw6268kky8qq0i3ayz3ak-CLPS2C-Compiler
unpacking source archive /nix/store/rnckcc5r1i6i46hlb40s5f0fyf65lf7y-keystone
source root is .
Running phase: patchPhase
applying patch /nix/store/km2a5r65sagbg0qmyq2j19qs0lvmghqk-dont_trim_leading_newline.patch
# ...
patching file keystone/bindings/csharp/Keystone.Net/Keystone.Net.csproj
Running phase: configureNuget
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./keystone/llvm/cmake/config.guess
Running phase: configurePhase
Executing dotnetConfigureHook
error: The name specified has already been added to the list of available package sources. Provide a unique name.
```
