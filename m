From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacspeak: 58.0 -> 59.0
Date: Thu, 10 Oct 2024 19:22:40 +0000
Message-ID: <291953.rc1795973277@nixpkgs.nixlore.dev>
In-Reply-To: <291953.patch.cff27f18aa1a@nixpkgs.nixlore.dev>
References: <291953@nixpkgs.nixlore.dev> <291953.patch.cff27f18aa1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291953#discussion_r1795973277
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emacspeak/package.nix b/pkgs/by-name/em/emacspeak/package.nix
> @@ -1,34 +1,37 @@
>  { lib
> -, stdenv
> +, emacs

Directly pulling in `emacs` has some issues:
- the unneeded `emacs` is in the closure of `emacs-nox.pkgs.emacspeak`
- native compilation results of `emacs-nox.pkgs.emacspeak`, if generated, will not be used by `emacs-nox`

---

BTW, the directory structure of `$out` is probably wrong because it is quite different from other packages in `emacsPackages`.
