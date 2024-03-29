From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: add __structuredAttrs support to setup hooks
Date: Fri, 29 Mar 2024 03:26:04 +0000
Message-ID: <299622.rc1544013430@nixpkgs.nixlore.dev>
In-Reply-To: <299622.rc1543834029@nixpkgs.nixlore.dev>
References: <299622@nixpkgs.nixlore.dev> <299622.rc1543834029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299622#discussion_r1544013430
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -178,10 +181,51 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  passthru.updateScript = gitUpdater {
> -    url = "https://gitlab.kitware.com/cmake/cmake.git";
> -    rev-prefix = "v";
> -    ignoredVersions = "-"; # -rc1 and friends
> +  passthru = {
> +    tests =
> +      let
> +        shellcheckBashSourceFile =

> The tests are merely shell-checking? Why?
> 
> In the worst hypothesis this files will never need a change before Cmake 4.

There was no test at all.

This PR merely fixes the shell script. All the CMake logic stays unchanged, including the CMakeList.txt patching, name extraction, and the result CMake command being executed.

Should I add some instrumentation tests to ensure that the script handles the specified flags correctly?

To be fair, the ShellCheck tests are not trivial as it seems, considering the vast quality improvement of `cmake/setup-hook.sh` just to pass the check.
