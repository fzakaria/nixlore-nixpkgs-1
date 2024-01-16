From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bcachefs: update comments, release-notes, only use IFS for bcachefs, update bcachefs-tools and module
Date: Tue, 16 Jan 2024 21:20:31 +0000
Message-ID: <279852.rc1454053186@nixpkgs.nixlore.dev>
In-Reply-To: <279852.patch.5a06c7fc22d6@nixpkgs.nixlore.dev>
References: <279852@nixpkgs.nixlore.dev> <279852.patch.5a06c7fc22d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279852#discussion_r1454053186
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -65,12 +65,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # FIXME: Try enabling this once the default linux kernel is at least 6.7
>    doCheck = false; # needs bcachefs module loaded on builder
>    checkFlags = [ "BCACHEFS_TEST_USE_VALGRIND=no" ];
>  
>    makeFlags = [
> -    "DESTDIR=${placeholder "out"}"
> -    "PREFIX="
> +    "PREFIX=${placeholder "out"}"

Changing this back because otherwise we get ``${output}/nix/...``.
