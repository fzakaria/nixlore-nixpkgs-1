From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcontrolcenter: init at 0.4.1
Date: Sat, 04 May 2024 18:55:56 +0000
Message-ID: <306216.rc1590085321@nixpkgs.nixlore.dev>
In-Reply-To: <306216.rc1590054006@nixpkgs.nixlore.dev>
References: <306216@nixpkgs.nixlore.dev> <306216.rc1590054006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306216#discussion_r1590085321
X-GitHub-Login: GrimmTheShrimp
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

fair call, use the replacements then. I went copying my own code for which i did not know it was deprecated when writing it.
Edited the suggestion to --replace-fail, if you want a different one do it in a commit instead of "commit suggested changes"
