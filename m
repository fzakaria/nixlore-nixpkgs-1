From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.3.5 -> 1.4.1
Date: Mon, 15 Jan 2024 22:05:32 +0000
Message-ID: <281216.rc1452768513@nixpkgs.nixlore.dev>
In-Reply-To: <281216.rc1452746926@nixpkgs.nixlore.dev>
References: <281216@nixpkgs.nixlore.dev> <281216.rc1452746926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281216#discussion_r1452768513
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -69,7 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
>    checkFlags = [ "BCACHEFS_TEST_USE_VALGRIND=no" ];
>  
>    makeFlags = [
> -    "PREFIX=${placeholder "out"}"
> +    "DESTDIR=${placeholder "out"}"
> +    "PREFIX="

They changed the flags. Copied what the nix config of the repo does:

https://github.com/koverstreet/bcachefs-tools/blob/master/build.nix#L49


Won't build without.
