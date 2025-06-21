From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sharkey: init at 2025.4.3
Date: Sat, 21 Jun 2025 04:23:24 +0000
Message-ID: <411635.rc2159858348@nixpkgs.nixlore.dev>
In-Reply-To: <411635.rc2145111867@nixpkgs.nixlore.dev>
References: <411635@nixpkgs.nixlore.dev> <411635.rc2145111867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411635#discussion_r2159858348
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sharkey.nix b/nixos/modules/services/web-apps/sharkey.nix
> @@ -0,0 +1,301 @@
> [...]
> +          wantedBy = [ "multi-user.target" ];
> +          startLimitBurst = 5;
> +          startLimitIntervalSec = 60;
> +          environment.MISSKEY_CONFIG_DIR = "/run/sharkey";
> +
> +          preStart = ''
> +            ln -s ${configFile} /run/sharkey/default.yml
> +          '';

Ohhhh, wait, I see what you mean (from `systemd.exec(5)`:
> In case of RuntimeDirectory= the innermost subdirectories are removed when the unit is stopped.

Yeah, that's totally unsuitable for the secrets use case. I think I'll go ahead and implement all these changes, good call!

I've opted to keep `RuntimeDirectory` around though, since it makes sense for `services.sharkey.settings.socket` to point inside there if specified.
