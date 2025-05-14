From: "tale" <tale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Wed, 14 May 2025 04:05:58 +0000
Message-ID: <398667.rc2087989551@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2047092300@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2047092300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2087989551
X-GitHub-Login: tale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -0,0 +1,108 @@
> [...]
> +        options = {
> +          enable = mkEnableOption "headplane-agent";
> +          package = mkPackageOption pkgs "headplane-agent" { };
> +          settings = mkOption {
> +            type = types.attrsOf [
> +              types.str
> +              types.bool
> +            ];

@StealthBadger747 open a PR sooner than later, its easier to get changes in and ship with `0.6.0` than after the fact. There's also the part where I would prefer to remove the upstream nix stuff if its not strictly necessary since it's being packaged in `nixpkgs`.
