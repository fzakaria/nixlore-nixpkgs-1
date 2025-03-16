From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-language-server: refactor to use GitHub release
Date: Sun, 16 Mar 2025 04:26:43 +0000
Message-ID: <388201.rc1997478558@nixpkgs.nixlore.dev>
In-Reply-To: <388201.rc1996178702@nixpkgs.nixlore.dev>
References: <388201@nixpkgs.nixlore.dev> <388201.rc1996178702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388201#discussion_r1997478558
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
> @@ -1,31 +1,52 @@
> [...]
>    version = "1.275.0";
>  
> -  src = fetchurl {
> -    url = "https://registry.npmjs.org/@github/copilot-language-server/-/copilot-language-server-${version}.tgz";
> -    hash = "sha256-OVqtwz9T5vSYAZc8nof0jXn7H40i1r7SAS6jK4xeSlo=";
> +  src = fetchzip {
> +    url = "https://github.com/github/copilot-language-server-release/releases/download/${finalAttrs.version}/copilot-language-server-native-${finalAttrs.version}.zip";
> +    hash = "sha256-tygL6bXYRtcBI0iEO02HXHflp7XX3l9s+0Z1XRoMqms=";

It seems this change is due to auto update, so rebased.
