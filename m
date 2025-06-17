From: "rrvsh" <rrvsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Tue, 17 Jun 2025 07:56:31 +0000
Message-ID: <412668.rc2151587363@nixpkgs.nixlore.dev>
In-Reply-To: <412668.rc2134578095@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.rc2134578095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2151587363
X-GitHub-Login: rrvsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,159 @@
> [...]
> +      };
> +      script = # sh
> +        ''
> +          cd ${cfg.logDir}
> +          export CONFIG_PATH=${configFile}
> +
> +          ${exportAll cfg.env}
> +          ${exportAllCredentials cfg.credentials}

Security-wise, not really. This is an upstream issue IMO as everything is required to be set as environment variables. I'm primarily doing it this way so we can cat secret files without permission issues
