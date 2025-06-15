From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: init darwin at 4.0.5.24
Date: Sun, 15 Jun 2025 14:42:40 +0000
Message-ID: <416709.rc2148177383@nixpkgs.nixlore.dev>
In-Reply-To: <416709.patch.69bee52cbace@nixpkgs.nixlore.dev>
References: <416709@nixpkgs.nixlore.dev> <416709.patch.69bee52cbace@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416709#discussion_r2148177383
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wechat/package.nix b/pkgs/by-name/we/wechat/package.nix
> @@ -49,8 +18,43 @@ appimageTools.wrapAppImage {
> [...]
> +          hash = "sha256-gBWcNQ1o1AZfNsmu1Vi1Kilqv3YbR+wqOod4XYAeVKo=";
> +        };
> +      };
> +    };
> +in
> +callPackage (if stdenvNoCC.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) {
> +  inherit pname meta;
> +  inherit (sources.${system}) version src;

```suggestion
  inherit (sources.${system} or throw "Unsupported system: ${system}") version src;
```

Here `sources.${system}` may break eval for exotic platforms, as here you don't have the `meta.platforms` guard from the derivation...
