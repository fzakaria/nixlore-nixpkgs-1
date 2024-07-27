From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwlb: init at 0-unstable-2024-05-17
Date: Sat, 27 Jul 2024 18:08:25 +0000
Message-ID: <325656.rc1693998654@nixpkgs.nixlore.dev>
In-Reply-To: <325656.patch.69df11a3d138@nixpkgs.nixlore.dev>
References: <325656@nixpkgs.nixlore.dev> <325656.patch.69df11a3d138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325656#discussion_r1693998654
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwlb/package.nix b/pkgs/by-name/dw/dwlb/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +, fetchFromGitHub
> +, writeText
> +, pkg-config
> +, wayland
> +, wayland-protocols
> +, pixman
> +, fcft
> +, conf ? null

null parameters are dangerous.
Use a guard Boolean:

```suggestion
# Boolean flags
, withCustomConfigDefH ? conf != null
# Configurable options
, configDefH ? null
```
