From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apparmor: 4.0.3 -> 4.1.0, rewrite
Date: Mon, 21 Apr 2025 09:55:41 +0000
Message-ID: <400430.rc2052208934@nixpkgs.nixlore.dev>
In-Reply-To: <400430.rc2052199881@nixpkgs.nixlore.dev>
References: <400430@nixpkgs.nixlore.dev> <400430.rc2052199881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400430#discussion_r2052208934
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apparmor-pam/package.nix b/pkgs/by-name/ap/apparmor-pam/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  sourceRoot = "${libapparmor.src.name}/changehat/pam_apparmor";
> +
> +  makeFlags = [ "USE_SYSTEM=1" ];
> +  installFlags = [ "DESTDIR=$(out)" ];
> +
> +  meta = libapparmor.meta // {
> +    description = "Mandatory access control system - PAM service";
> +    broken = stdenv.hostPlatform != stdenv.buildPlatform;

Relevant log (building x86_64-linx from aarch64-linux):
```
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/si7wv0psd4df7bqq71ppcfw7sprlz9j8-bash-5.2p37/bin/bash USE_SYSTEM=1
/nix/store/si7wv0psd4df7bqq71ppcfw7sprlz9j8-bash-5.2p37/bin/bash: line 1: pkg-config: command not found
/nix/store/si7wv0psd4df7bqq71ppcfw7sprlz9j8-bash-5.2p37/bin/bash: line 1: /nix/store/w4gm8546mvar4v259b57yj6hm537pql9-glibc-x86_64-unknown-linux-gnu-2.40-66-bin/bin/ldconfig: cannot execute binary file: Exec format error
Makefile:64: ***
 ************************************************************************
 Unable to find libapparmor installed on this system; either
 install libapparmor devel packages, set the LIBAPPARMOR variable
 manually, or build against in-tree libapparmor.
 ************************************************************************
.  Stop.
```
