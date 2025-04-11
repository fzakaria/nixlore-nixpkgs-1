From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redumper: init at build_657
Date: Fri, 11 Apr 2025 13:38:17 +0000
Message-ID: <364796.rc2039583730@nixpkgs.nixlore.dev>
In-Reply-To: <364796.patch.cf5ef623c094@nixpkgs.nixlore.dev>
References: <364796@nixpkgs.nixlore.dev> <364796.patch.cf5ef623c094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364796#discussion_r2039583730
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  cmake,
> +  ninja,
> +  llvmPackages,
> +}:
> +
> +llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {

```suggestion
# redumper is using C++ modules, this requires latest C++20 compiler and build tools
llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
```
Always good to document why something other than default stdenv is used.
