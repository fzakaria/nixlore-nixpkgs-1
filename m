From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaci: init at 0-unstable-2024-12-10
Date: Fri, 31 Jan 2025 14:43:09 +0000
Message-ID: <276142.rc1937425442@nixpkgs.nixlore.dev>
In-Reply-To: <276142.patch.1431978735c1@nixpkgs.nixlore.dev>
References: <276142@nixpkgs.nixlore.dev> <276142.patch.1431978735c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276142#discussion_r1937425442
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flaci/package.nix b/pkgs/by-name/fl/flaci/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  dontNpmBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,share/flaci}
> +    cp -r appmenu.html favicon.ico flaci.html flaci.js flaciLogo.png i18n images index.html languageselect.html libs main.js package.json preload.js renderer.js styles views $out/share/flaci/
> +    makeWrapper ${electron}/bin/electron $out/bin/FLACI \

```suggestion
    makeWrapper ${lib.getExe electron} $out/bin/FLACI \
```
