From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: packaging cleanups
Date: Wed, 03 Jul 2024 22:20:42 +0000
Message-ID: <314687.rc1664871519@nixpkgs.nixlore.dev>
In-Reply-To: <314687.patch.b803189674cb@nixpkgs.nixlore.dev>
References: <314687@nixpkgs.nixlore.dev> <314687.patch.b803189674cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314687#discussion_r1664871519
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam/default.nix b/pkgs/os-specific/linux/pam/default.nix
> @@ -37,11 +37,13 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    preConfigure = lib.optionalString (stdenv.hostPlatform.libc == "musl") ''

This appears to be no longer necessary: https://github.com/linux-pam/linux-pam/commit/1d1d3b59af50c40efcc74f9c3f37b446a921e83e

`pkgsMusl.pam` builds without it.
