From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Thu, 04 Apr 2024 13:14:07 +0000
Message-ID: <284010.rc1551667315@nixpkgs.nixlore.dev>
In-Reply-To: <284010.rc1551308509@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev> <284010.rc1551308509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#discussion_r1551667315
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -0,0 +1,220 @@
> [...]
> +    ln -s $out/bin/zed-stable $out/bin/zed
> +    install -D ${src}/crates/zed/resources/app-icon@2x.png $out/share/icons/hicolor/1024x1024@2x/apps/Zed.png
> +    install -D ${src}/crates/zed/resources/app-icon.png $out/share/icons/hicolor/512x512/apps/Zed.png
> +    cp -r ${
> +      makeDesktopItem {
> +        name = "dev.zed.Zed";
> +        exec = "zed-stable %F";
> +        tryExec = "zed-stable";

You seem to be tracking the "stable" release channel and the [upstream Linux packaging script](https://github.com/zed-industries/zed/blob/main/script/bundle-linux#L95) uses `-$channel` suffixes on the binaries in order to support having stable, preview, nightly and development builds installed at the same time, so I just went ahead and copied that behaviour.

There is definitely a good argument to be made that this is not really necessary in nixpkgs because of how Nix works, even if we choose to have separate -stable and -preview packages later on.
