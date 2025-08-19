From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Tue, 19 Aug 2025 11:39:28 +0000
Message-ID: <416165.rc2284976294@nixpkgs.nixlore.dev>
In-Reply-To: <416165.rc2190157224@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.rc2190157224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r2284976294
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
> @@ -0,0 +1,609 @@
> [...]
> +          ''
> +        ]
> +      else
> +        [ ];
> +
> +    users.users = mkIf (cfg.user == "sabnzbd") {
> +      sabnzbd = {
> +        uid = config.ids.uids.sabnzbd;

Read up on nixos uid management a bit and it seems that existing users maintain their uids even if the config is changed, so that seems to be fine. Removed the hardcoded options in favor of `isSystemUser`.
