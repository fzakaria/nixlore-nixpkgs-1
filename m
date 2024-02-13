From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/navidrome: add user/group options, ensure dirs exist/are valid & format changes
Date: Tue, 13 Feb 2024 23:28:40 +0000
Message-ID: <288687.rc1488715522@nixpkgs.nixlore.dev>
In-Reply-To: <288687.patch.1c0d10e4f449@nixpkgs.nixlore.dev>
References: <288687@nixpkgs.nixlore.dev> <288687.patch.1c0d10e4f449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288687#discussion_r1488715522
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -1,84 +1,140 @@
> [...]
> +
> +      systemd = {
> +        tmpfiles.settings.navidromeDirs = {
> +          "${cfg.settings.DataFolder or WorkingDirectory}"."d" = {
> +            mode = "700";
> +            inherit (cfg) user group;
> +          };
> +          "${cfg.settings.CacheFolder or WorkingDirectory + "/cache"}"."d" = {

Either use a string interpolation or parenthesis to make this clearer.
