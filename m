From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devhub: init at 0.120.0
Date: Sun, 07 Jul 2024 15:15:28 +0000
Message-ID: <324499.rc1667713955@nixpkgs.nixlore.dev>
In-Reply-To: <324499.patch.9ae5c4310534@nixpkgs.nixlore.dev>
References: <324499@nixpkgs.nixlore.dev> <324499.patch.9ae5c4310534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324499#discussion_r1667713955
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devhub/package.nix b/pkgs/by-name/de/devhub/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://devhubapp.com/";
> +    description = "Desktop app to help you manage GitHub Notifications";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ ByteSudoer ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +  };

Maybe we could use the sources as the list of supported platforms?

```suggestion
  sources = {
    x86_64-darwin = {
      url = "https://github.com/devhubapp/devhub/releases/download/v${version}/DevHub-${version}.dmg";
      hash = "sha256-1vNI++u9mssvCkVU/6tjVHmrPyEFwKlLbB113c+S1MI=";
    };
    x86_64-linux = {
      url = "https://github.com/devhubapp/devhub/releases/download/v${version}/DevHub-${version}.AppImage";
      hash = "sha256-KGIEM8+dNhUeIXhu1nuo78XA+EUXvLrYeaMHk+VY0sY=";
    };
  };
  
  src = fetchurl (sources.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}"));

  meta = {
    homepage = "https://devhubapp.com/";
    description = "Desktop app to help you manage GitHub Notifications";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ ByteSudoer ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = lib.attrNames sources;
  };
```
