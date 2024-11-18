From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iio-oscilloscope: init at 0.17
Date: Mon, 18 Nov 2024 13:42:02 +0000
Message-ID: <280521.rc1846608675@nixpkgs.nixlore.dev>
In-Reply-To: <280521.patch.b2aa67fb8190@nixpkgs.nixlore.dev>
References: <280521@nixpkgs.nixlore.dev> <280521.patch.b2aa67fb8190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280521#discussion_r1846608675
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ii/iio-oscilloscope/package.nix b/pkgs/by-name/ii/iio-oscilloscope/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    repo = finalAttrs.pname;
> +    rev = "v${finalAttrs.version}-master";
> +    hash = "sha256-wCeOLAkrytrBaXzUbNu8z2Ayz44M+b+mbyaRoWHpZYU=";
> +  };
> +
> +  postPatch = ''
> +    # error: 'idx' may be used uninitialized
> +    substituteInPlace plugins/lidar.c --replace-warn "int i, j, idx;" "int i, j, idx = 0;"

```suggestion
    substituteInPlace plugins/lidar.c --replace-fail "int i, j, idx;" "int i, j, idx = 0;"
```
