From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sharkey: init at 2025.4.3
Date: Sun, 22 Jun 2025 21:53:01 +0000
Message-ID: <411635.rc2160503386@nixpkgs.nixlore.dev>
In-Reply-To: <411635.rc2145111867@nixpkgs.nixlore.dev>
References: <411635@nixpkgs.nixlore.dev> <411635.rc2145111867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411635#discussion_r2160503386
X-GitHub-Login: hesiod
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

Yeah, that all sounds good.
I had similar thoughts `RuntimeDirectory`, i.e. keep it around because it doesn't hurt and users might expect it exists.
