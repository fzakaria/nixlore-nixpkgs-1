From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Sat, 08 Mar 2025 01:47:16 +0000
Message-ID: <380731.rc1985924650@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc1985768885@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc1985768885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r1985924650
X-GitHub-Login: NyCodeGHG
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

You don't need an extra user for that, only root needs to be able to read a file for systemd's EnvironmentFile.
DynamicUser=true doesn't do anything if there is already a user with that name. 
We should use DynamicUser over an extra user if there is no good reason not to.
