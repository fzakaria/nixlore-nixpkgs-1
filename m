From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devhub: init at 0.120.0
Date: Fri, 22 Nov 2024 11:47:02 +0000
Message-ID: <324499.rc1853792091@nixpkgs.nixlore.dev>
In-Reply-To: <324499.patch.9ae5c4310534@nixpkgs.nixlore.dev>
References: <324499@nixpkgs.nixlore.dev> <324499.patch.9ae5c4310534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324499#discussion_r1853792091
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devhub/package.nix b/pkgs/by-name/de/devhub/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    };
> +    x86_64-linux = {
> +      url = "https://github.com/devhubapp/devhub/releases/download/v${version}/DevHub-${version}.AppImage";
> +      hash = "sha256-KGIEM8+dNhUeIXhu1nuo78XA+EUXvLrYeaMHk+VY0sY=";
> +    };
> +  };
> +
> +  src = fetchurl (sources.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}"));

```suggestion
  src = fetchurl (sources.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}"));
```
