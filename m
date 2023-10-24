From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtdutils: fix cross compilation by setting AR in makeFlags
Date: Tue, 24 Oct 2023 21:27:31 +0000
Message-ID: <263179.rc1370834287@nixpkgs.nixlore.dev>
In-Reply-To: <263179.patch.c911e9927158@nixpkgs.nixlore.dev>
References: <263179@nixpkgs.nixlore.dev> <263179.patch.c911e9927158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263179#discussion_r1370834287
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mtdutils/default.nix b/pkgs/tools/filesystems/mtdutils/default.nix
> @@ -20,6 +20,10 @@ stdenv.mkDerivation rec {
>      (enableFeature doCheck "tests")
>    ];
>  
> +  makeFlags = [
> +    "AR:=$(AR)"

TIL that `:=` can be used on the command line.
