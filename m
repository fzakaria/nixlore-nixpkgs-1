From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mattermost: 9.11.11 -> 10.5.2; use formats.json; squash systemd-tmpfiles warning
Date: Sun, 26 Jan 2025 00:54:56 +0000
Message-ID: <376838.rc1929635258@nixpkgs.nixlore.dev>
In-Reply-To: <376838.patch.9f23ed664437@nixpkgs.nixlore.dev>
References: <376838@nixpkgs.nixlore.dev> <376838.patch.9f23ed664437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376838#discussion_r1929635258
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -147,32 +147,29 @@ let
>      else
>        throw "Invalid database driver: ${cfg.database.driver}";
>  
> -  mattermostPluginDerivations =
> -    with pkgs;
> -    map (
> -      plugin:
> -      stdenv.mkDerivation {

No CC needed in these, and we can symlink prior to repacking.
