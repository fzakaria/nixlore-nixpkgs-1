From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stardust-xr-kiara: init at 0-unstable-2024-07-07
Date: Thu, 31 Oct 2024 06:13:01 +0000
Message-ID: <324404.rc1823814365@nixpkgs.nixlore.dev>
In-Reply-To: <324404.patch.80458ba97944@nixpkgs.nixlore.dev>
References: <324404@nixpkgs.nixlore.dev> <324404.patch.80458ba97944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324404#discussion_r1823814365
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stardust-xr-kiara/package.nix b/pkgs/by-name/st/stardust-xr-kiara/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    owner = "stardustxr";
> +    repo = "kiara";
> +    rev = "7daaa0a2e3822d949e6c4abf93af159eae9a544a";
> +    hash = "sha256-5j83e2kcCStPgbwAkr3OFjOpJIErXAPJ6z06BlmtuHE=";
> +  };
> +
> +  NIRI_CONFIG = "${src}/src/niri_config.kdl";
> +  STARDUST_RES_PREFIXES = "${src}/res";

Nitpick: Let's use `__structuredAttrs`-friendly values.

```suggestion
  env = {
    NIRI_CONFIG = "${src}/src/niri_config.kdl";
    STARDUST_RES_PREFIXES = "${src}/res";
  };
```
