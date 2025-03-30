From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove references to older emacsen
Date: Sun, 30 Mar 2025 02:09:33 +0000
Message-ID: <389689.rc2020047361@nixpkgs.nixlore.dev>
In-Reply-To: <389689.patch.28b350fbff86@nixpkgs.nixlore.dev>
References: <389689@nixpkgs.nixlore.dev> <389689.patch.28b350fbff86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389689#discussion_r2020047361
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -78,21 +77,20 @@
> [...]
> +  withImageMagick ? false,
>    withMailutils ? true,
>    withMotif ? false,
>    withNS ? stdenv.hostPlatform.isDarwin && !(variant == "macport" || noGui),
>    withPgtk ? false,
>    withSelinux ? stdenv.hostPlatform.isLinux,
> -  withSQLite3 ? lib.versionAtLeast version "29",
> +  withSQLite3 ? lib.versionAtLeast version "30",

If the idea is to support only versions newer than 30, why not just default to true?
```suggestion
  withSQLite3 ? true,
```
