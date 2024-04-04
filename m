From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] valeStyles: init
Date: Thu, 04 Apr 2024 05:27:08 +0000
Message-ID: <301204.rc1550940586@nixpkgs.nixlore.dev>
In-Reply-To: <301204.patch.c354f95643da@nixpkgs.nixlore.dev>
References: <301204@nixpkgs.nixlore.dev> <301204.patch.c354f95643da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301204#discussion_r1550940586
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/vale/styles.nix b/pkgs/tools/text/vale/styles.nix
> @@ -0,0 +1,118 @@
> [...]
> +      pname = "vale-style-${name}";
> +      installPhase = ''
> +        runHook preInstall
> +        install -Dm644 ${stylePath}/*.yml -t "$out/share/vale/styles/${name}"
> +        runHook postInstall
> +      '';
> +      meta = {
> +        platforms = lib.platforms.all;

```suggestion
        platforms = lib.platforms.all;
        inherit (vale.meta) maintainers;
```
Might be good to inherit the maintainers from vale?
