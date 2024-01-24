From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyk: init at 3.26.0
Date: Wed, 24 Jan 2024 11:57:01 +0000
Message-ID: <265301.rc1464809491@nixpkgs.nixlore.dev>
In-Reply-To: <265301.r1841205652@nixpkgs.nixlore.dev>
References: <265301@nixpkgs.nixlore.dev> <265301.r1841205652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265301#discussion_r1464809491
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/anyk/default.nix b/pkgs/applications/misc/anyk/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +    makeWrapper $out/bin/anyk-java $out/bin/anyk --add-flags "-cp ${lib.concatStringsSep ":" extraClasspath}:$out/opt/abevjava.jar hu.piller.enykp.gui.framework.MainFrame"
> +
> +    mkdir -p $out/share/applications $out/share/pixmaps $out/share/icons
> +
> +    copyDesktopItems
> +
> +    ln -s -s $out/opt/abevjava.png $out/share/pixmaps/anyk.png
> +    ln -s -s $out/opt/abevjava.png $out/share/icons/anyk.png

`-s -s` above, is that intended?
