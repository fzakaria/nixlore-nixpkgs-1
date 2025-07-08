From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ExpressVPN 3.52.0.2 -> 5.0.1.11498
Date: Tue, 08 Jul 2025 08:13:15 +0000
Message-ID: <392292.rc2191802197@nixpkgs.nixlore.dev>
In-Reply-To: <392292.r2996444617@nixpkgs.nixlore.dev>
References: <392292@nixpkgs.nixlore.dev> <392292.r2996444617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392292#discussion_r2191802197
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/expressvpn/package.nix b/pkgs/by-name/ex/expressvpn/package.nix
> @@ -1,115 +1,178 @@
> [...]
> -      runHook postInstall
> +      mkdir -p $out/libexec/expressvpn
> +      cp -r ${archDir}/expressvpnfiles/* $out/libexec/expressvpn/
> +      find $out/libexec/expressvpn/lib -name '*.so*' -exec chmod -x '{}' +
> +      mkdir -p $out/share/icons/hicolor/256x256/apps
> +      cp ${archDir}/installfiles/app-icon.png $out/share/icons/hicolor/256x256/apps/expressvpn.png
> +      mkdir -p $out/share/applications
> +      cp ${archDir}/installfiles/expressvpn.desktop $out/share/applications/

Why remove executable permissions on those `.so`?

```suggestion
      install -Dt "$out/libexec/expressvpn" ${archDir}/expressvpnfiles/*
      install -Dt "$out/share/icons/hicolor/256x256/apps" ${archDir}/installfiles/app-icon.png
      install -Dt "$out/share/applications" ${archDir}/installfiles/expressvpn.desktop
```
