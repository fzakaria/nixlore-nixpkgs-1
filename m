From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jaxlib: fetchAttrs reproducibility
Date: Mon, 01 Jul 2024 08:25:00 +0000
Message-ID: <323681.rc1660665019@nixpkgs.nixlore.dev>
In-Reply-To: <323681.rc1660344283@nixpkgs.nixlore.dev>
References: <323681@nixpkgs.nixlore.dev> <323681.rc1660344283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323681#discussion_r1660665019
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -374,13 +374,20 @@ let
> [...]
> +              x86_64-linux = "";
> +              aarch64-linux = "";
>              }
>          ).${effectiveStdenv.system} or (throw "jaxlib: unsupported system: ${effectiveStdenv.system}");
> +
> +        # Non-reproducible fetch https://github.com/NixOS/nixpkgs/issues/321920#issuecomment-2184940546
> +        preInstall = ''
> +          cat << \EOF > "$bazelOut/external/go_sdk/versions.json"

alternativley (needs findutils and moreutils)
```
find -name "*.json" -exec sh -c "jq --sort-keys < {} | sponge {}" \;
```
