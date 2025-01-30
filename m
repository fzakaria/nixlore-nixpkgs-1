From: "omares" <omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: init module
Date: Thu, 30 Jan 2025 23:57:26 +0000
Message-ID: <374070.rc1936468752@nixpkgs.nixlore.dev>
In-Reply-To: <374070.rc1936388039@nixpkgs.nixlore.dev>
References: <374070@nixpkgs.nixlore.dev> <374070.rc1936388039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374070#discussion_r1936468752
X-GitHub-Login: omares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
> @@ -0,0 +1,166 @@
> [...]
> +  utils,
> +  ...
> +}:
> +
> +let
> +  cfg = config.services.recyclarr;
> +  format = pkgs.formats.yaml { };
> +  configPath = "/var/lib/recyclarr/config.json";

Removed `workingDir` in favor of `StateDirectory` approach.
