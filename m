From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/suwayomi-server: init at 0.7.0
Date: Thu, 18 Jan 2024 22:34:31 +0000
Message-ID: <281871.rc1458046468@nixpkgs.nixlore.dev>
In-Reply-To: <281871@nixpkgs.nixlore.dev>
References: <281871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281871#discussion_r1458046468
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.nix b/nixos/modules/services/web-apps/tachidesk-server.nix
> @@ -0,0 +1,254 @@
> [...]
> +
> +        configFile = pkgs.writeText "server.conf" (lib.pipe cfg.settings [
> +          (settings: lib.recursiveUpdate settings {
> +            server.basicAuthPasswordFile = null;
> +            server.basicAuthPassword =
> +              if settings.server.basicAuthEnabled
> +              then "$TACHIDESK_SERVER_BASIC_AUTH_PASSWORD"
> +              else null;

Same kind of style suggestion as above - not required but IMO easier to read.

```suggestion
                then "$TACHIDESK_SERVER_BASIC_AUTH_PASSWORD"
                else null;
```
