From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: add `extraConfig` / `extraScripts` options for WirePlumber 0.5
Date: Mon, 04 Mar 2024 14:19:27 +0000
Message-ID: <292115.rc1511239575@nixpkgs.nixlore.dev>
In-Reply-To: <292115.rc1508560051@nixpkgs.nixlore.dev>
References: <292115@nixpkgs.nixlore.dev> <292115.rc1508560051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292115#discussion_r1511239575
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -24,6 +60,224 @@ in
> [...]
> +          default = { };
> +          example = {
> +            "41-celluloid-default-volume" = ''
> +              table.insert (stream_defaults.rules, {
> +                {
> +                  matches = {
> +                    {
> +                      { "application.name", "matches", "io.github.celluloid_player.Celluloid" },

I've added an example to the bluetooth and policy Lua config each. I gotta note that I've not tested these examples. I might try to today or in the next few days, but especially the policy config seems a bit hard to test since I know of nothing that actually uses policy defined endpoints at the moment (in the usual desktop setup of wireplumber that I have). Then again, maybe I just need to look harder.
