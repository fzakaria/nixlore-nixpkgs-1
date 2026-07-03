From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-sk: init at 5.0
Date: Fri, 03 Jul 2026 17:38:51 +0000
Message-ID: <371555.rc3521248917@nixpkgs.nixlore.dev>
In-Reply-To: <371555.patch.29f825fedcdd@nixpkgs.nixlore.dev>
References: <371555@nixpkgs.nixlore.dev> <371555.patch.29f825fedcdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371555#discussion_r3521248917
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eid-sk/package.nix b/pkgs/by-name/ei/eid-sk/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  extraPkgs = pkgs: [ pkgs.pcsclite ];
> +
> +  extraInstallCommands = ''
> +    install -m 444 -D ${appimageContents}/eid-klient-mw.desktop $out/share/applications/${pname}.desktop
> +    install -m 444 -D ${appimageContents}/sk_logo.svg $out/share/icons/hicolor/512x512/apps/sk_logo.svg
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace "Exec=AppRun --no-sandbox %U" "Exec=$out/bin/eID_Client"

```suggestion
      --replace "Exec=AppRun --no-sandbox %U" "Exec=eID_Client"
```
#308324
