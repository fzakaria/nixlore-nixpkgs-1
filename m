From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium-next: init at 0.90.4
Date: Thu, 31 Oct 2024 08:14:45 +0000
Message-ID: <348144.rc1824049757@nixpkgs.nixlore.dev>
In-Reply-To: <348144.patch.d891e2f1d258@nixpkgs.nixlore.dev>
References: <348144@nixpkgs.nixlore.dev> <348144.patch.d891e2f1d258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348144#discussion_r1824049757
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/trilium-next/desktop.nix b/pkgs/applications/office/trilium-next/desktop.nix
> @@ -0,0 +1,114 @@
> [...]
> +    installPhase = ''
> +      mkdir -p $out/Applications
> +      cp -r *.app $out/Applications
> +    '';
> +  };
> +
> +in
> +if stdenv.isDarwin then darwin else linux

```suggestion
if stdenv.hostPlatform.isDarwin then darwin else linux
```
