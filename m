From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaiasky: init at 3.7.1
Date: Fri, 27 Mar 2026 15:36:56 +0000
Message-ID: <390356.rc3001712160@nixpkgs.nixlore.dev>
In-Reply-To: <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
References: <390356@nixpkgs.nixlore.dev> <390356.patch.ee19f70a5003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390356#discussion_r3001712160
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaiasky/package.nix b/pkgs/by-name/ga/gaiasky/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    data = ./deps.json;
> +  };
> +
> +  # The build output is stored in releases/gaiasky-version-version instead of releases/gaiasky-.
> +  postPatch = ''
> +    substituteInPlace build.gradle \
> +      --replace "def cmd = \"git describe --abbrev=0 --tags HEAD\"" "def cmd = \"echo ${finalAttrs.version}\"" \
> +      --replace "cmd = \"git rev-parse --short HEAD\"" "cmd = \"echo ${finalAttrs.version}\"" \

```suggestion
      --replace-fail "cmd = \"git rev-parse --short HEAD\"" "cmd = \"echo ${finalAttrs.version}\"" \
```
