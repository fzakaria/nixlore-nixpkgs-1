From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] saxon: add query and transform binaries; clean-up
Date: Wed, 12 Mar 2025 22:45:27 +0000
Message-ID: <386860.rc1992394901@nixpkgs.nixlore.dev>
In-Reply-To: <386860.patch.4d657c9c560a@nixpkgs.nixlore.dev>
References: <386860@nixpkgs.nixlore.dev> <386860.patch.4d657c9c560a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386860#discussion_r1992394901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/saxon/default.nix b/pkgs/development/libraries/java/saxon/default.nix
> @@ -36,21 +37,33 @@ let
> [...]
> +        ];
> +        dontUnpack = true;
> +
> +        installPhase =
> +          ''
> +            unzip $src -d $out
> +            mkdir -p $out/bin $out/share $out/share/java
> +            cp -s "$out"/*.jar "$out/share/java/"  # */

```suggestion
            cp -s "$out"/*.jar "$out/share/java/"
```
