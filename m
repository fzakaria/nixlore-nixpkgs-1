From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: 0.176.1 -> 0.176.2
Date: Thu, 06 Mar 2025 22:12:41 +0000
Message-ID: <387735.rc1984122576@nixpkgs.nixlore.dev>
In-Reply-To: <387735.patch.f2367e7d85d9@nixpkgs.nixlore.dev>
References: <387735@nixpkgs.nixlore.dev> <387735.patch.f2367e7d85d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387735#discussion_r1984122576
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -270,8 +275,8 @@ rustPlatform.buildRustPackage rec {
>        install -Dm755 $release_target/zed $out/libexec/zed-editor
>        install -Dm755 $release_target/cli $out/bin/zeditor
>  
> -      install -Dm644 ${src}/crates/zed/resources/app-icon@2x.png $out/share/icons/hicolor/1024x1024@2x/apps/zed.png
> -      install -Dm644 ${src}/crates/zed/resources/app-icon.png $out/share/icons/hicolor/512x512/apps/zed.png
> +      install -Dm644 ${finalAttrs.src}/crates/zed/resources/app-icon@2x.png $out/share/icons/hicolor/1024x1024@2x/apps/zed.png
> +      install -Dm644 ${finalAttrs.src}/crates/zed/resources/app-icon.png $out/share/icons/hicolor/512x512/apps/zed.png

```suggestion
      install -Dm644 $src/crates/zed/resources/app-icon@2x.png $out/share/icons/hicolor/1024x1024@2x/apps/zed.png
      install -Dm644 $src/crates/zed/resources/app-icon.png $out/share/icons/hicolor/512x512/apps/zed.png
```

Might as well access it through the shell variable
