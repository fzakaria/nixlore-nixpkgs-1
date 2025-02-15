From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_man-pages:_6.9.1_=E2=86=92_6.11;_clean_up_&_pro?= =?utf-8?q?vide_update_script?=
Date: Sat, 15 Feb 2025 22:02:45 +0000
Message-ID: <382390.rc1957198919@nixpkgs.nixlore.dev>
In-Reply-To: <382390.patch.0bf298395140@nixpkgs.nixlore.dev>
References: <382390@nixpkgs.nixlore.dev> <382390.patch.0bf298395140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382390#discussion_r1957198919
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/man-pages/package.nix b/pkgs/by-name/ma/man-pages/package.nix
> @@ -7,29 +7,24 @@
> [...]
> -    # appear in PATH unless it has a /bin folder. Without the change
> -    # 'nix-shell -p man-pages' does not pull in the search paths.
> -    # See 'man 5 manpath' for the lookup order.
> -    mkdir -p $out/bin
> +  makeFlags = [
> +    "-R"
> +    "VERSION=${finalAttrs.version}"
> +    "prefix=$(out)"

This relies on bash eval, IIUC.

But that won't work nicely with `__structuredAttrs` enabled.

`placeholder` was the better alternative.
