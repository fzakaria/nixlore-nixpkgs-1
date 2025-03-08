From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Sat, 08 Mar 2025 21:43:46 +0000
Message-ID: <380731.rc1986160736@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc1985768885@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc1985768885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r1986160736
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,107 @@
> [...]
> +  meta.maintainers = with lib.maintainers; [ BonusPlay ];
> +
> +  options.services.beszel.agent = {
> +    enable = lib.mkEnableOption "beszel agent";
> +
> +    package = lib.mkPackageOption pkgs "beszel" { };
> +
> +    user = lib.mkOption {

I think you're right in this case. It helps when something is config file (loaded during runtime) and not env file. Applied suggestion :+1:
