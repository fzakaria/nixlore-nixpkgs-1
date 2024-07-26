From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caido: 0.33.0 -> 0.39.0
Date: Fri, 26 Jul 2024 19:38:26 +0000
Message-ID: <328499.rc1693508584@nixpkgs.nixlore.dev>
In-Reply-To: <328499.patch.8a6f1018de93@nixpkgs.nixlore.dev>
References: <328499@nixpkgs.nixlore.dev> <328499.patch.8a6f1018de93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328499#discussion_r1693508584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caido/package.nix b/pkgs/by-name/ca/caido/package.nix
> @@ -1,40 +1,92 @@
> [...]
> +    extraPkgs = pkgs: [ pkgs.libthai ];
> +
> +    extraInstallCommands = ''
> +      install -m 444 -D ${appimageContents}/caido.desktop -t $out/share/applications
> +      install -m 444 -D ${appimageContents}/caido.png \
> +        $out/share/icons/hicolor/512x512/apps/caido.png
> +      source "${makeWrapper}/nix-support/setup-hook"
> +      wrapProgram $out/bin/${pname} \

```suggestion
      wrapProgram $out/bin/caido \
```
see the pname overuse tracking issue
