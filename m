From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cable: init at 0.10.9
Date: Fri, 12 Jun 2026 23:21:32 +0000
Message-ID: <530353.rc3406727479@nixpkgs.nixlore.dev>
In-Reply-To: <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
References: <530353@nixpkgs.nixlore.dev> <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530353#discussion_r3406727479
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260612232132.ObU0Du6XCrMZQcwpqlNQkQdF6LNXy2nyHdCkYKVk9bQ@z>

> diff --git a/pkgs/by-name/ca/cable/package.nix b/pkgs/by-name/ca/cable/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    cp $src/connection-manager.py \
> +       $out/${python3.sitePackages}/connection-manager.py
> +
> +    mkdir -p $out/share/icons/hicolor/scalable/apps
> +    cp $src/*.svg $out/share/icons/hicolor/scalable/apps
> +    # index.theme is required for Qt to recognise this as a valid icon search path.
> +    cp ${hicolor-icon-theme}/share/icons/hicolor/index.theme \
> +       $out/share/icons/hicolor/index.theme

I think you can remove the need to copy this manually by adding `hicolor-icon-theme` to the `nativeBuildInputs` or `propagatedBuildInputs` (not sure which is more appropriate), as it will automatically use the [setup hook](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/hi/hicolor-icon-theme/setup-hook.sh)
