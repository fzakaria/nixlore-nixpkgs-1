From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: patch test needspkgmod.d
Date: Mon, 28 Oct 2024 06:08:37 +0000
Message-ID: <351090.rc1818425278@nixpkgs.nixlore.dev>
In-Reply-To: <351090.rc1818266125@nixpkgs.nixlore.dev>
References: <351090@nixpkgs.nixlore.dev> <351090.rc1818266125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351090#discussion_r1818425278
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmd/generic.nix b/pkgs/by-name/dm/dmd/generic.nix
> @@ -105,6 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
>    '' + lib.optionalString (lib.versionAtLeast version "2.089.0" && lib.versionOlder version "2.092.2") ''
>      rm dmd/compiler/test/dshell/test6952.d
>    '' + lib.optionalString (lib.versionAtLeast version "2.092.2") ''
> +    rm dmd/compiler/test/fail_compilation/needspkgmod.d

Sweet, I didn't know there was a patch fixing this test.
