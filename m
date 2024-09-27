From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss-bridge: Remove pkg patch, adapt nixos service
Date: Fri, 27 Sep 2024 14:59:15 +0000
Message-ID: <331295.rc1778759253@nixpkgs.nixlore.dev>
In-Reply-To: <331295.patch.aa0fc3e8b872@nixpkgs.nixlore.dev>
References: <331295@nixpkgs.nixlore.dev> <331295.patch.aa0fc3e8b872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331295#discussion_r1778759253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rss-bridge.nix b/nixos/modules/services/web-apps/rss-bridge.nix
> @@ -112,15 +112,13 @@ in
> [...]
> -        group = cfg.group;
> -      };
> -    in {
> -      "${configAttr.FileCache.path}".d = perm;
> -      "${cfg.dataDir}/config.ini.php".z = perm;
> +
> +    systemd.tmpfiles.settings.rss-bridge = mkIf (hasAttrByPath ["FileCache" "path"] configAttr) {
> +      "${configAttr.FileCache.path}".d = {

Should we instead define a default for this option in the submodule?
