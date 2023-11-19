From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Sun, 19 Nov 2023 00:05:46 +0000
Message-ID: <266880.rc1398291664@nixpkgs.nixlore.dev>
In-Reply-To: <266880.patch.cf594a3b838f@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev> <266880.patch.cf594a3b838f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#discussion_r1398291664
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/docuseal.nix b/nixos/modules/services/web-apps/docuseal.nix
> @@ -0,0 +1,143 @@
> [...]
> +    NODE_ENV = "production";
> +    WORKDIR = "/var/lib/docuseal";
> +
> +    PORT = toString (cfg.port);
> +    HOST = cfg.host;
> +  } // lib.optionalAttrs (cfg.database_url != null) {
> +    DATABASE_URL = cfg.database_url;
> +  } // cfg.extraConfig;

What is the point of introducing the option `database_url` instead of using `extraConfig.DATABASE_URL` ?
