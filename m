From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcontrolcenter: init at 0.4.1
Date: Sat, 04 May 2024 18:38:58 +0000
Message-ID: <306216.rc1590077654@nixpkgs.nixlore.dev>
In-Reply-To: <306216.rc1590054006@nixpkgs.nixlore.dev>
References: <306216@nixpkgs.nixlore.dev> <306216.rc1590054006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306216#discussion_r1590077654
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcontrolcenter/package.nix b/pkgs/by-name/mc/mcontrolcenter/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    install -Dm755 helper/mcontrolcenter-helper $out/libexec/mcontrolcenter-helper
> +    install -Dm644  $src/resources/mcontrolcenter.svg $out/share/icons/hicolor/32x32/apps/mcontrolcenter.svg
> +    install -Dm644 $src/src/helper/mcontrolcenter-helper.conf $out/share/dbus-1/system.d/mcontrolcenter-helper.conf
> +    mkdir -p $out/share/dbus-1/system-services
> +    echo "[D-BUS Service]" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
> +    echo "Name=mcontrolcenter.helper" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
> +    echo "Exec=$out/libexec/mcontrolcenter-helper" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
> +    echo "User=root" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service

Nice, thanks ! But `--replace` is deprecated: https://github.com/NixOS/nixpkgs/pull/260776
