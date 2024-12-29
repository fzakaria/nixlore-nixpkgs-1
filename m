From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: 0.21-unstable-2021-09-01 -> 0.22
Date: Sun, 29 Dec 2024 17:38:52 +0000
Message-ID: <368294.rc1899168917@nixpkgs.nixlore.dev>
In-Reply-To: <368294.patch.88b274611d59@nixpkgs.nixlore.dev>
References: <368294@nixpkgs.nixlore.dev> <368294.patch.88b274611d59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368294#discussion_r1899168917
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
> @@ -10,33 +10,23 @@
> [...]
> -    (fetchpatch {
> -      name = "fix-use-after-free.patch";
> -      url = "https://github.com/freebsd/atf/commit/fb22f3837bcfdce5ce8b3c0e18af131bb6902a02.patch";
> -      hash = "sha256-p4L3sxSYfMSzwKrUDlEZpoJydbaK3Hcbvn90KlPHkic=";
> -    })
> +    # https://github.com/freebsd/atf/issues/88
> +    # https://github.com/freebsd/atf/pull/85
> +    ./pr-85.patch

~~Why is this patch being included in-tree instead of using `fetchpatch`?~~ Also, please include a comment explaining why the patch is being applied in addition to the upstream issue references.

Edit: I assume it’s included because the PR hasn’t been committed and could be GC’d.
