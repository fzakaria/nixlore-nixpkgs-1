From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cable: init at 0.10.9
Date: Fri, 12 Jun 2026 23:13:08 +0000
Message-ID: <530353.rc3406699049@nixpkgs.nixlore.dev>
In-Reply-To: <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
References: <530353@nixpkgs.nixlore.dev> <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530353#discussion_r3406699049
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260612231308.eJdDyTppgeS-XrU1WewqzmLX4rGqwQQrMOodU-6C9ec@z>

> diff --git a/pkgs/by-name/ca/cable/package.nix b/pkgs/by-name/ca/cable/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    mkdir -p $out/share/icons/hicolor/scalable/apps
> +    cp $src/*.svg $out/share/icons/hicolor/scalable/apps
> +    # index.theme is required for Qt to recognise this as a valid icon search path.
> +    cp ${hicolor-icon-theme}/share/icons/hicolor/index.theme \
> +       $out/share/icons/hicolor/index.theme
> +
> +    install -Dm644 $src/com.github.magillos.cable.desktop \
> +      $out/share/applications/com.github.magillos.cable.desktop

nit

(also, everywhere you mentioned `$src` it's redundant, as the working directory for the build would already be the source directory)

```suggestion
    install -Dm644 com.github.magillos.cable.desktop -t $out/share/applications
```
