From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bongocat: init at 0.6.2
Date: Fri, 04 Jul 2025 09:40:19 +0000
Message-ID: <422358.rc2184878217@nixpkgs.nixlore.dev>
In-Reply-To: <422358.patch.dc45a9c7c449@nixpkgs.nixlore.dev>
References: <422358@nixpkgs.nixlore.dev> <422358.patch.dc45a9c7c449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422358#discussion_r2184878217
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bongocat/package.nix b/pkgs/by-name/bo/bongocat/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +    mkdir -p $out/usr/lib/BongoCat/assets
> +    cp -r src-tauri/assets/* $out/usr/lib/BongoCat/assets/
> +
> +    makeWrapper $out/libexec/bongocat $out/bin/bongocat \
> +      --set APPDIR $out \
> +      --set LD_LIBRARY_PATH ${lib.makeLibraryPath [ libayatana-appindicator ]}:$LD_LIBRARY_PATH
> +  '';

```suggestion
    runHook postInstall
  '';
```
