From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kikoplay: init at 1.0.3
Date: Thu, 28 Nov 2024 07:08:25 +0000
Message-ID: <354929.rc1861617319@nixpkgs.nixlore.dev>
In-Reply-To: <354929.patch.0cd0e98df198@nixpkgs.nixlore.dev>
References: <354929@nixpkgs.nixlore.dev> <354929.patch.0cd0e98df198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354929#discussion_r1861617319
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kikoplay/package.nix b/pkgs/by-name/ki/kikoplay/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    rev = "${version}";
> +    hash = "sha256-y+sT0aHDvKFNaJIxnGxDXZXUiCzuXVF7FPc8t//RMW4=";
> +  };
> +
> +  nativeBuildInputs = [
> +    libsForQt5.qmake
> +    qt5.wrapQtAppsHook
> +    makeWrapper

```suggestion
    makeWrapper
    qt5.qtwebsockets # required here by qmake
```
Otherwise the build fails if you enable `strictDeps = true`.

Package LGTM besides this.
