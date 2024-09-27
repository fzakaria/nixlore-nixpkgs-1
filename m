From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss-bridge: Remove pkg patch, adapt nixos service
Date: Fri, 27 Sep 2024 17:51:04 +0000
Message-ID: <331295.rc1778961545@nixpkgs.nixlore.dev>
In-Reply-To: <331295.rc1778759253@nixpkgs.nixlore.dev>
References: <331295@nixpkgs.nixlore.dev> <331295.rc1778759253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331295#discussion_r1778961545
X-GitHub-Login: Mynacol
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

I tried to change the option type from `attrsOf (attrsOf (oneOf [ bool int str (listOf str) ]))` to a submodule type with the specific FileCache.path option. That might work, but might allow new not-really-valid constructs (but you could add arbitrary config fields anyways already)
