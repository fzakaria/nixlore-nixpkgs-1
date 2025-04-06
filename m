From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_u-config:_0.33.1_=E2=86=92_0.34.0?=
Date: Sun, 06 Apr 2025 21:14:10 +0000
Message-ID: <396618.rc2030273236@nixpkgs.nixlore.dev>
In-Reply-To: <396618.patch.94e16086add9@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev> <396618.patch.94e16086add9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618#discussion_r2030273236
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
> @@ -1,43 +1,8 @@
> [...]
> -    license = lib.licenses.unlicense;
> -    maintainers = with lib.maintainers; [ sigmanificient ];
> -    platforms = lib.platforms.all;
> -  };
> -})
> +pkg-config-wrapper {
> +  pkg-config = u-config-unwrapped;
> +}

I know it's copied from my PR but over time I came to dislike this approach. I think this should be done directly in `pkgs/top-level/all-packages.nix` similarly to `pkgconf` and `pkg-config`. Vet nixpkgs will fail but I think we should ignore that.
