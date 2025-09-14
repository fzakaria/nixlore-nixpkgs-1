From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 14 Sep 2025 10:44:12 +0000
Message-ID: <398587.rc2347249559@nixpkgs.nixlore.dev>
In-Reply-To: <398587.r3221954867@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.r3221954867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347249559
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
> @@ -118,8 +118,6 @@ stdenv.mkDerivation (finalAttrs: {
>      # almost cross-compiles, however fails with
>      # ** (process:9234): WARNING **: Failed to load shared library '/nix/store/...-networkmanager-aarch64-unknown-linux-gnu-1.38.2/lib/libnm.so.0' referenced by the typelib: /nix/store/...-networkmanager-aarch64-unknown-linux-gnu-1.38.2/lib/libnm.so.0: cannot open shared object file: No such file or directory
>      "-Ddocs=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
> -    # We don't use firewalld in NixOS
> -    "-Dfirewalld_zone=false"

Q: does this have any effect on users using networkmanager who aren't using firewalld?
