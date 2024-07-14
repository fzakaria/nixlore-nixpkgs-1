From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] decklink: init at 14.0.1a2
Date: Sun, 14 Jul 2024 17:54:13 +0000
Message-ID: <325811.rc1677178355@nixpkgs.nixlore.dev>
In-Reply-To: <325811.patch.f634371d2115@nixpkgs.nixlore.dev>
References: <325811@nixpkgs.nixlore.dev> <325811.patch.f634371d2115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325811#discussion_r1677178355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/{bin,share/doc,lib/systemd/system}
> +    cp -r $unpacked/usr/share/doc/desktopvideo $out/share/doc
> +    cp $unpacked/usr/lib/*.so $out/lib
> +    cp $unpacked/usr/lib/systemd/system/DesktopVideoHelper.service $out/lib/systemd/system
> +    cp $unpacked/usr/lib/blackmagic/DesktopVideo/DesktopVideoHelper $out/bin/
> +    substituteInPlace $out/lib/systemd/system/DesktopVideoHelper.service --replace "/usr/lib/blackmagic/DesktopVideo/DesktopVideoHelper" "$out/bin/DesktopVideoHelper"

```suggestion
    substituteInPlace $out/lib/systemd/system/DesktopVideoHelper.service \
      --replace-fail "/usr/lib/blackmagic/DesktopVideo/DesktopVideoHelper" "$out/bin/DesktopVideoHelper"
```
