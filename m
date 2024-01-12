From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Fri, 12 Jan 2024 20:29:52 +0000
Message-ID: <280501.rc1450897946@nixpkgs.nixlore.dev>
In-Reply-To: <280501.r1818966581@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev> <280501.r1818966581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#discussion_r1450897946
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/c2ffi/default.nix b/pkgs/development/tools/misc/c2ffi/default.nix
> @@ -12,7 +12,7 @@ in
>  
>  llvmPackages.stdenv.mkDerivation {
>    pname = "c2ffi-${c2ffiBranch}";
> -  version = "unstable-2021-06-15";
> +  version = "11.0.0.0-unstable-2021-06-15";

This ends up with 2 LLVM 11 version numbers in its full name, due to the previous tag already being a base LLVM version. The one in `pname` can likely be dropped?

`c2ffi-llvm-11.0.0-11.0.0.0-unstable-2021-06-15`
