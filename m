From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] telegram-mac-bin: init at 13.4.0.283679
Date: Fri, 08 Aug 2025 06:40:07 +0000
Message-ID: <403243.rc2262070595@nixpkgs.nixlore.dev>
In-Reply-To: <403243.patch.0dac36987704@nixpkgs.nixlore.dev>
References: <403243@nixpkgs.nixlore.dev> <403243.patch.0dac36987704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403243#discussion_r2262070595
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telegram-mac-bin/package.nix b/pkgs/by-name/te/telegram-mac-bin/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    url = "https://osx.telegram.org/updates/Telegram-${version}.app.zip";
> +    sha256 = "iwueBSX22m/KIJvB+JC6RD8U0XOZSURyObfVjrcP5yw=";
> +  };
> +
> +  buildPhase = ''
> +    mkdir -p $out/Applications/${meta.mainProgram}.app
> +    cp -r Contents $out/Applications/${meta.mainProgram}.app/
> +  '';

```suggestion
  dontBuild = true;

  installPhase = with finalAttrs.meta; ''
    runHook preInstall

    mkdir -p $out/Applications/${mainProgram}.app
    cp -r Contents $out/Applications/${mainProgram}.app/

    runHook postInstall
  '';
```
