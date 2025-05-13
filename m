From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: init mautrix-discord module
Date: Tue, 13 May 2025 16:41:24 +0000
Message-ID: <404871.rc2087239912@nixpkgs.nixlore.dev>
In-Reply-To: <404871.rc2087232787@nixpkgs.nixlore.dev>
References: <404871@nixpkgs.nixlore.dev> <404871.rc2087232787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404871#discussion_r2087239912
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,324 @@
> [...]
> +in
> +{
> +  options = {
> +    services.mautrix-discord = {
> +      enable = lib.mkEnableOption "Mautrix-Discord, a Matrix-Discord puppeting/relay-bot bridge";
> +
> +      settings = lib.mkOption rec {
> +        apply = lib.recursiveUpdate default;

We should probably only create options for settings that aren't already just default in mautrix-discord.
