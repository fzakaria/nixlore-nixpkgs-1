From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dput-ng: Add missing dependency python3Packages.distro-info, install required configuration files
Date: Mon, 16 Jun 2025 22:11:00 +0000
Message-ID: <417346.rc2150983777@nixpkgs.nixlore.dev>
In-Reply-To: <417346.patch.96eca034d0b7@nixpkgs.nixlore.dev>
References: <417346@nixpkgs.nixlore.dev> <417346.patch.96eca034d0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417346#discussion_r2150983777
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distro-info/default.nix b/pkgs/development/python-modules/distro-info/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    tag = "debian/${version}";
> +    hash = "sha256-wbB3ZcdMhTsY/xbe/Tzkwgyqe8DTLpKFvhBHV6uKhT4=";
> +  };
> +  sourceRoot = "source/python";
> +
> +  postPatch = ''
> +    substituteInPlace distro_info.py \
> +      --replace /usr/share/distro-info ${distro-info-data}/share/distro-info

```suggestion
      --replace-fail /usr/share/distro-info ${distro-info-data}/share/distro-info
```
