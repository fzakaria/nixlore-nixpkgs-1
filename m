From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_man-pages:_6.9.1_=E2=86=92_6.11;_clean_up_&_pro?= =?utf-8?q?vide_update_script?=
Date: Sat, 15 Feb 2025 22:23:23 +0000
Message-ID: <382390.rc1957201364@nixpkgs.nixlore.dev>
In-Reply-To: <382390.rc1957198919@nixpkgs.nixlore.dev>
References: <382390@nixpkgs.nixlore.dev> <382390.rc1957198919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382390#discussion_r1957201364
X-GitHub-Login: illdefined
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

If I understand correctly, `$(out)` is evaluated by make, which will first check if a make variable by that name exists and then check the process environment. That of course only works if the `out` variable is available in the build shell and exported.

Does that change with `__structuredAttrs`?
