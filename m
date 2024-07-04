From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: packaging cleanups
Date: Thu, 04 Jul 2024 07:18:18 +0000
Message-ID: <314687.rc1665246780@nixpkgs.nixlore.dev>
In-Reply-To: <314687.rc1664871519@nixpkgs.nixlore.dev>
References: <314687@nixpkgs.nixlore.dev> <314687.rc1664871519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314687#discussion_r1665246780
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam/default.nix b/pkgs/os-specific/linux/pam/default.nix
> @@ -37,11 +37,13 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    preConfigure = lib.optionalString (stdenv.hostPlatform.libc == "musl") ''

updated this patch to remove the preConfigure.

Alpine (where we took this from) also dropped these sed bits <https://gitlab.alpinelinux.org/alpine/aports/-/commit/e51f5c2997fd7a2140d417b6ddad1cec2cec9952>
