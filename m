From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Fri, 02 Feb 2024 03:39:27 +0000
Message-ID: <285660.rc1475484602@nixpkgs.nixlore.dev>
In-Reply-To: <285660.patch.c3c09a31e6fb@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.patch.c3c09a31e6fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1475484602
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xppen/package.nix b/pkgs/by-name/xp/xppen/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +        runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +        substituteInPlace $out/share/applications/xppentablet.desktop \
> +          --replace "/usr/lib/pentablet/PenTablet.sh" "PenTablet" \
> +          --replace "/usr/share/icons/hicolor/256x256/apps/xppentablet.png" "xppentablet"
> +  '';

We don't really have that many style guidelines yet (waiting for [RFC 166](https://github.com/NixOS/rfcs/pull/166)), but 2 space indents is part of the ones we have: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#syntax

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin $out/share
    cp -r App/usr/lib/pentablet/. $out/bin
    rm $out/bin/PenTablet.sh
    cp -r App/usr/share/. $out/share
    rm -r $out/bin/lib
    cp -r App/lib $out/lib
    runHook postInstall
  '';

  postInstall = ''
    substituteInPlace $out/share/applications/xppentablet.desktop \
      --replace "/usr/lib/pentablet/PenTablet.sh" "PenTablet" \
      --replace "/usr/share/icons/hicolor/256x256/apps/xppentablet.png" "xppentablet"
  '';
```
