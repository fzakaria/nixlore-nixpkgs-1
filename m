From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeshow: init at 1.2.1
Date: Fri, 22 Nov 2024 09:35:51 +0000
Message-ID: <332658.rc1853618828@nixpkgs.nixlore.dev>
In-Reply-To: <332658.patch.220f0db432b6@nixpkgs.nixlore.dev>
References: <332658@nixpkgs.nixlore.dev> <332658.patch.220f0db432b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332658#discussion_r1853618828
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freeshow/package.nix b/pkgs/by-name/fr/freeshow/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +          hash = "sha256-OO0uQ6oS1GKiBGz3Qt9jDCY+qdWlgTOY+SiLJB5xQ3c=";
> +        };
> +        x86_64-linux = {
> +          url = "https://github.com/ChurchApps/FreeShow/releases/download/v${version}/FreeShow-${version}.AppImage";
> +          hash = "sha256-RBI8IkxY6Xd36vCVDJy9sqpEisB/48hwQo+mg5XTCOs=";
> +        };
> +      }
> +      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.system}");

It won't evaluate for platforms absent from the list of supported platforms anyway
```suggestion
      .${stdenv.hostPlatform.system};
```
