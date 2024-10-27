From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autotier: init at 1.2.0, lib45d: init at 0.3.6, nixos/autotierfs: init module
Date: Sun, 27 Oct 2024 18:31:56 +0000
Message-ID: <335846.rc1818156514@nixpkgs.nixlore.dev>
In-Reply-To: <335846.patch.9c4822421b23@nixpkgs.nixlore.dev>
References: <335846@nixpkgs.nixlore.dev> <335846.patch.9c4822421b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335846#discussion_r1818156514
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autotier/package.nix b/pkgs/by-name/au/autotier/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    # fix "error: 'uintmax_t' has not been declared" build failure until next release
> +    (fetchpatch {
> +      url = "https://github.com/45Drives/autotier/commit/d447929dc4262f607d87cbc8ad40a54d64f5011a.patch";
> +      hash = "sha256-0ab8YBgdJMxBHfOgUsgPpyUE1GyhAU3+WCYjYA2pjqo=";
> +    })
> +    # Unvendor rocksdb (nixpkgs already applies RTTI and PORTABLE flags) and use pkg-config for flags
> +    (fetchpatch {
> +      url = "https://github.com/45Drives/autotier/compare/master...philipwilk:autotier:unvendor.patch";

This isn't reproducible enough. I think you should either fetch  each commit individually or add all commits as patches to Nixpkgs.
