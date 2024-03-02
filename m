From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellwerksim-launcher: init at 1.0.0
Date: Sat, 02 Mar 2024 20:47:58 +0000
Message-ID: <292862.rc1510055931@nixpkgs.nixlore.dev>
In-Reply-To: <292862.patch.a966aeeadffc@nixpkgs.nixlore.dev>
References: <292862@nixpkgs.nixlore.dev> <292862.patch.a966aeeadffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292862#discussion_r1510055931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stellwerksim-launcher/package.nix b/pkgs/by-name/st/stellwerksim-launcher/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  cargoHash = "sha256-+JIHv5ZoSKFzWE7WOBEZwuX8t1x567tRonHw2ZaQN2I=";
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/stellwerksim-launcher --set PATH ${lib.makeBinPath [
> +      # Hard requirements
> +      adoptopenjdk-icedtea-web
> +    ]}
> +    copyDesktopItems

```suggestion
    wrapProgram $out/bin/stellwerksim-launcher \
      --set PATH ${lib.makeBinPath [
        # Hard requirements
        adoptopenjdk-icedtea-web
      ]}
```
that is run automatically
