From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_u-config:_0.33.1_=E2=86=92_0.34.0?=
Date: Mon, 28 Apr 2025 14:38:03 +0000
Message-ID: <396618.rc2063806879@nixpkgs.nixlore.dev>
In-Reply-To: <396618.patch.2eb1e8a66d78@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev> <396618.patch.2eb1e8a66d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618#discussion_r2063806879
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u-/u-config-unwrapped/package.nix b/pkgs/by-name/u-/u-config-unwrapped/package.nix
> @@ -0,0 +1,166 @@
> [...]
> +
> +      maintainers = with lib.maintainers; [
> +        sigmanificient
> +        marcin-serwin
> +        mvs
> +      ];
> +
> +      platforms = lib.platforms.all;

NIT: The new version has stricter requirements due to `--list-all` support.
```suggestion
      platforms = with lib.platforms; unix ++ windows;
```
