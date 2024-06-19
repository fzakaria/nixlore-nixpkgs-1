From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: init
Date: Wed, 19 Jun 2024 05:24:53 +0000
Message-ID: <320266.rc1645420206@nixpkgs.nixlore.dev>
In-Reply-To: <320266.rc1645254630@nixpkgs.nixlore.dev>
References: <320266@nixpkgs.nixlore.dev> <320266.rc1645254630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320266#discussion_r1645420206
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/versionCheckHook.section.md b/doc/hooks/versionCheckHook.section.md
> @@ -0,0 +1,35 @@
> [...]
> +Note that for [`buildPythonPackage`](#buildpythonpackage-function) and [`buildPythonApplication`](#buildpythonapplication-function), `doInstallCheck` is enabled by default.
> +
> +It does so in a clean environment (using `env --ignore-environment`), and it checks for the `${version}` string in both the `stdout` and the `stderr` of the command. It will report to you in the build log the output it received and it will fail the build if it failed to find `${version}`.
> +
> +The variables that this phase control are:
> +
> +- `dontVersionCheck`: Disable adding this hook to the [`preDistPhases`](#var-stdenv-preDist). Useful if you do want to load the bash functions of the hook, but run them differently.
> +- `versionCheckProgram`: The full path to the program that should print the `${version}` string. Defaults roughly to `$out/bin/$pname`.

> "full path" is problematic, or at least very confusing.
> 
> I would assume setting `versionCheckProgram = "$out/bin/foobar";` will not expand `$out`, 

Correct.

> and i'm not sure if `${placeholder "out"}bin/foobar` will work, since whether the placeholder is known ahead of the build or only after the build is finished may vary.

Really? I thought that once all the inputs to a derivation are known to Nix, it knows the output path of it...

> A canonical example of how to set this correctly is much appreciated.

Using `placeholder` worked for me, so I added an example and mentioned the fact that `$out` is not expanded and `placeholder` will probably always be needed. I also checked this interface like this:

```patch
diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index 7b8db4c7c3c2..2a1540d8918b 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
+  versionCheckProgram = "${placeholder "out"}/bin/hello";
+  versionCheckProgramArg = "--version";
 
   # Give hello some install checks for testing purpose.
   postInstallCheck = ''
```

And it worked according to the build log.
