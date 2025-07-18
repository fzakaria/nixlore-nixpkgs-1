From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Phoenix & Dove: init at 2025.02.21.1
Date: Fri, 18 Jul 2025 17:04:43 +0000
Message-ID: <380398.rc2216523654@nixpkgs.nixlore.dev>
In-Reply-To: <380398.patch.7dfb264fa27f@nixpkgs.nixlore.dev>
References: <380398@nixpkgs.nixlore.dev> <380398.patch.7dfb264fa27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380398#discussion_r2216523654
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phoenix/package.nix b/pkgs/by-name/ph/phoenix/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +        url = "https://codeberg.org/celenity/Phoenix/raw/tag/${finalAttrs.version}/archives/phoenix.zip";
> +        hash = "sha256-YFziMQiw0xAcMfjHQacz42zYDg9OihordfD7kRqYgPo=";
> +        stripRoot = false;
> +        # general.config.filename is hard-coded to mozilla.cfg in wrapFirefox, so removing this setting:
> +        postFetch = ''
> +          sed -i '/general.config.filename/d' $out/prefs/phoenix-desktop.js
> +        '';
> +      };

Was there any attempt made to build from source here? It looks like there is some build tooling in the upstream repo.
