From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptabase: init at 1.35.3
Date: Thu, 25 Jul 2024 00:17:32 +0000
Message-ID: <313918.rc1690613478@nixpkgs.nixlore.dev>
In-Reply-To: <313918.patch.35342f72d701@nixpkgs.nixlore.dev>
References: <313918@nixpkgs.nixlore.dev> <313918.patch.35342f72d701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313918#discussion_r1690613478
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heptabase/package.nix b/pkgs/by-name/he/heptabase/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  extraInstallCommands = ''
> +    install -Dm444 ${appimageContents}/project-meta.desktop -t $out/share/applications

```suggestion
    install -Dm444 ${appimageContents}/project-meta.desktop -t $out/share/applications/heptabase.desktop
```
