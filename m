From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiasl: init at 1.1.67
Date: Wed, 10 Apr 2024 04:21:53 +0000
Message-ID: <302104.rc1558820214@nixpkgs.nixlore.dev>
In-Reply-To: <302104.patch.5e0952e26454@nixpkgs.nixlore.dev>
References: <302104@nixpkgs.nixlore.dev> <302104.patch.5e0952e26454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302104#discussion_r1558820214
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xi/xiasl/package.nix b/pkgs/by-name/xi/xiasl/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +      --replace-quiet 'appInfo.filePath() + "/iasl"' '"${acpica-tools}/bin/iasl"' \
> +      --replace-quiet 'appInfo.filePath() + "/acpidump"' '"${acpica-tools}/bin/acpidump"' \
> +  '';
> +
> +  postInstall = ''
> +    icon_size="$(identify -format "%wx%h" icon.png)"
> +    mkdir -p "$out/share/icons/hicolor/$icon_size/apps"
> +    cp icon.png "$out/share/icons/hicolor/$icon_size/apps/xiasl.png"

```suggestion
    install -Dm644 icon.png "$out/share/pixmaps/xiasl.png"
```

These two lines are unnecessary.
```
icon_size="$(identify -format "%wx%h" icon.png)"
mkdir -p "$out/share/icons/hicolor/$icon_size/apps"
```
