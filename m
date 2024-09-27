From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss-bridge: Remove pkg patch, adapt nixos service
Date: Fri, 27 Sep 2024 16:06:16 +0000
Message-ID: <331295.rc1778855688@nixpkgs.nixlore.dev>
In-Reply-To: <331295.rc1778759253@nixpkgs.nixlore.dev>
References: <331295@nixpkgs.nixlore.dev> <331295.rc1778759253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331295#discussion_r1778855688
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

I agree. The default is currently "injected" [here](https://github.com/Mynacol/nixpkgs/blob/9ae073cc67a71788893bed86134152a25fedb448/nixos/modules/services/web-apps/rss-bridge.nix#L8). Instead it should be moved inside of the config option. Could you aid me changing this? The config option should be a generic option, but `config.FileCache.path` should be explicitly listed and having the intended default value.
