From: "Tommimon" <Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcontrolcenter: init at 0.4.1
Date: Mon, 06 May 2024 10:09:49 +0000
Message-ID: <306216.rc1590800581@nixpkgs.nixlore.dev>
In-Reply-To: <306216.rc1590347367@nixpkgs.nixlore.dev>
References: <306216@nixpkgs.nixlore.dev> <306216.rc1590347367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306216#discussion_r1590800581
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcontrolcenter/package.nix b/pkgs/by-name/mc/mcontrolcenter/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 mcontrolcenter $out/bin/mcontrolcenter
> +    install -Dm755 helper/mcontrolcenter-helper $out/libexec/mcontrolcenter-helper
> +    install -Dm644 $src/resources/mcontrolcenter.svg $out/share/icons/hicolor/32x32/apps/mcontrolcenter.svg
> +    install -Dm644 $src/src/helper/mcontrolcenter-helper.conf $out/share/dbus-1/system.d/mcontrolcenter-helper.conf
> +    install -Dm644 $src/src/helper/mcontrolcenter.helper.service $out/share/dbus-1/system-services/mcontrolcenter.helper.service
> +    substituteInPlace $out/share/dbus-1/system-services/mcontrolcenter.helper.service --replace-fail "/usr" "$out"

> this looks like a patch to me, so if this could go with the other `substituteInPlace` inside `postPatch`, it would be even better I guess.

Moved `substituteInPlace` inside `postPatch`, also updated `installPhase` to use the patched version of `mcontrolcenter.helper.service`
