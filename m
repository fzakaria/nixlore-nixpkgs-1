From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clps2c-compiler: init at 1.0.1
Date: Sun, 08 Sep 2024 23:34:05 +0000
Message-ID: <339716.rc1749395721@nixpkgs.nixlore.dev>
In-Reply-To: <339716.rc1745230544@nixpkgs.nixlore.dev>
References: <339716@nixpkgs.nixlore.dev> <339716.rc1745230544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339716#discussion_r1749395721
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

Can't seem to get any other value to work, setting it to an arbitrary value gives:
```
$ nix-build -A clps2c-compiler.passthru.fetch-deps && ./result
this derivation will be built:
  /nix/store/k9s43p1kxyakbvwin2f8qj8dmkzfzw98-CLPS2C-Compiler-1.0.1-fetch-deps.drv
building '/nix/store/k9s43p1kxyakbvwin2f8qj8dmkzfzw98-CLPS2C-Compiler-1.0.1-fetch-deps.drv'...
/nix/store/s05akyd1bk2j0i88swhcjy3j9mj16zxm-CLPS2C-Compiler-1.0.1-fetch-deps
Running phase: createNugetDirs
The template "NuGet Config" was created successfully.

Processing post-creation actions...


Package source with Name: _nix added successfully.
Running phase: unpackPhase
unpacking source archive /nix/store/vpzlad5blm0vw6268kky8qq0i3ayz3ak-CLPS2C-Compiler
unpacking source archive /nix/store/rnckcc5r1i6i46hlb40s5f0fyf65lf7y-keystone
source root is asdf
chmod: cannot access 'asdf': No such file or directory
```

And setting it to `CLPS2C-Compiler` will cause patchPhase to fail due to the patch paths no loner lining up.

If I modify the patch file paths (haven't figured out how to get the keystone patch to work since it's now outside of `sourceRoot`, just skipped it for now) will cause this error:
```
$ nix-build -A clps2c-compiler.passthru.fetch-deps && ./result
this derivation will be built:
  /nix/store/7b788c0w24h1cag8cwqr81brvb52z6z6-CLPS2C-Compiler-1.0.1-fetch-deps.drv
building '/nix/store/7b788c0w24h1cag8cwqr81brvb52z6z6-CLPS2C-Compiler-1.0.1-fetch-deps.drv'...
/nix/store/x2mq3acws270d1d3448iriqn0kh8a0f8-CLPS2C-Compiler-1.0.1-fetch-deps
Running phase: createNugetDirs
The template "NuGet Config" was created successfully.

Processing post-creation actions...


Package source with Name: _nix added successfully.
Running phase: unpackPhase
unpacking source archive /nix/store/vpzlad5blm0vw6268kky8qq0i3ayz3ak-CLPS2C-Compiler
unpacking source archive /nix/store/rnckcc5r1i6i46hlb40s5f0fyf65lf7y-keystone
source root is CLPS2C-Compiler
Running phase: patchPhase
applying patch /nix/store/lqj1h8kcqs7x1wi0pi3r4r6r2mb5s59i-dont_trim_leading_newline.patch
patching file CLPS2C-Compiler/Program.cs
applying patch /nix/store/j22539r3bvipkhmhvrn2y6xzp7403aaj-build_fixes.patch
patching file CLPS2C-Compiler/Program.cs
Hunk #1 succeeded at 1162 (offset -4 lines).
Hunk #2 succeeded at 1197 (offset -4 lines).
Hunk #3 succeeded at 1585 (offset -4 lines).
Hunk #4 succeeded at 1803 (offset -4 lines).
Hunk #5 succeeded at 1811 (offset -4 lines).
Hunk #6 succeeded at 1830 (offset -4 lines).
Hunk #7 succeeded at 1908 (offset -4 lines).
Hunk #8 succeeded at 1936 (offset -4 lines).
Hunk #9 succeeded at 1976 (offset -4 lines).
Hunk #10 succeeded at 2004 (offset -4 lines).
Hunk #11 succeeded at 2036 (offset -4 lines).
Hunk #12 succeeded at 2055 (offset -4 lines).
Hunk #13 succeeded at 2068 (offset -4 lines).
Hunk #14 succeeded at 2085 (offset -4 lines).
Hunk #15 succeeded at 2108 (offset -4 lines).
patching file CLPS2C-Compiler/Util.cs
applying patch /nix/store/0jvi1cf7i1zcqc2zl875disxwlpd0yxb-remove_platformtarget.patch
patching file CLPS2C-Compiler/CLPS2C-Compiler.csproj
applying patch /nix/store/53w431v9ns38dqs10kip9fgynziflrx7-use_compiled_keystone.patch
patching file CLPS2C-Compiler/CLPS2C-Compiler.csproj
Hunk #1 succeeded at 27 with fuzz 1 (offset -1 lines).
applying patch /nix/store/x65lhqpywd8yhan1ava4sj1mi7vywmgb-set_langversion.patch
patching file CLPS2C-Compiler/CLPS2C-Compiler.csproj
Hunk #1 succeeded at 5 with fuzz 2.
applying patch /nix/store/ddqg3b2nddgf6lrm2pwdjvmpd605n02a-set_runtimeidentifiers.patch
patching file CLPS2C-Compiler/CLPS2C-Compiler.csproj
Hunk #1 succeeded at 3 with fuzz 1.
Running phase: configureNuget
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Executing dotnetConfigureHook
  Determining projects to restore...
/nix/store/n0wda6awc5i1a1jmmdsxsr6j7ypbdw6g-dotnet-sdk-8.0.401/sdk/8.0.401/NuGet.targets(174,5): error : Access to the path '/tmp/nix-shell.AOHshk/tmp.Htz4W03LTP/keystone/bindings/csharp/Keystone.Net/obj' is denied. [/tmp/nix-shell.AOHshk/tmp.Htz4W03LTP/CLPS2C-Compiler/CLPS2C-Compiler/CLPS2C-Compiler.csproj]
/nix/store/n0wda6awc5i1a1jmmdsxsr6j7ypbdw6g-dotnet-sdk-8.0.401/sdk/8.0.401/NuGet.targets(174,5): error :   Permission denied [/tmp/nix-shell.AOHshk/tmp.Htz4W03LTP/CLPS2C-Compiler/CLPS2C-Compiler/CLPS2C-Compiler.csproj]
```
