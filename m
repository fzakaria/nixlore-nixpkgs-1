From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcontrolcenter: init at 0.4.1
Date: Sun, 12 May 2024 13:27:31 +0000
Message-ID: <306216.rc1597637748@nixpkgs.nixlore.dev>
In-Reply-To: <306216.patch.cf77d47c8327@nixpkgs.nixlore.dev>
References: <306216@nixpkgs.nixlore.dev> <306216.patch.cf77d47c8327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306216#discussion_r1597637748
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcontrolcenter/package.nix b/pkgs/by-name/mc/mcontrolcenter/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    install -Dm755 helper/mcontrolcenter-helper $out/libexec/mcontrolcenter-helper
> +    install -Dm644 $src/resources/mcontrolcenter.svg $out/share/icons/hicolor/32x32/apps/mcontrolcenter.svg
> +    install -Dm644 $src/src/helper/mcontrolcenter-helper.conf $out/share/dbus-1/system.d/mcontrolcenter-helper.conf
> +    install -Dm644 ../src/helper/mcontrolcenter.helper.service $out/share/dbus-1/system-services/mcontrolcenter.helper.service
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Don't use `finalAttrs` with `meta = with lib;`, as `with` doesn't shadow.
