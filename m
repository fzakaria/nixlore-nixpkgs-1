From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.avante-nvim: Init at 2024-09-15
Date: Mon, 09 Sep 2024 06:20:30 +0000
Message-ID: <339921.rc1749628539@nixpkgs.nixlore.dev>
In-Reply-To: <339921.patch.2f227e4ff5f7@nixpkgs.nixlore.dev>
References: <339921@nixpkgs.nixlore.dev> <339921.patch.2f227e4ff5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339921#discussion_r1749628539
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    buildPhase = ''
> +      export PKG_CONFIG_PATH=${openssl.dev}/lib/pkgconfig:$PKG_CONFIG_PATH
> +      make BUILD_FROM_SOURCE=true
> +    '';
> +
> +    installPhase = ''
> +      mkdir -p $out
> +      cp ./build/*.so $out/

```suggestion
      cp ./build/*.{dylib,so} $out/
```
