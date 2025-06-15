From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sharkey: init at 2025.4.3
Date: Sun, 15 Jun 2025 01:16:14 +0000
Message-ID: <411635.rc2147393413@nixpkgs.nixlore.dev>
In-Reply-To: <411635.rc2145111867@nixpkgs.nixlore.dev>
References: <411635@nixpkgs.nixlore.dev> <411635.rc2145111867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411635#discussion_r2147393413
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

Sharkey doesn't read anything from `RuntimeDirectory` by default, unless configured to through eg. environment variable. I think it still makes sense to have it though, as a destination for people to link secrets into (eg. via sops-nix). Do you have any suggestions for that use case? I can make the other conf changes (not opposed to them, all good ideas) but I think it should still stay for the secrets use case.
