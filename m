From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] filebrowser: 2.23.0 -> 2.28.0, add service module
Date: Thu, 25 Apr 2024 20:42:18 +0000
Message-ID: <289750.rc1580100666@nixpkgs.nixlore.dev>
In-Reply-To: <289750.patch.eb40383d2637@nixpkgs.nixlore.dev>
References: <289750@nixpkgs.nixlore.dev> <289750.patch.eb40383d2637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289750#discussion_r1580100666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filebrowser.nix b/nixos/modules/services/web-apps/filebrowser.nix
> @@ -0,0 +1,181 @@
> [...]
> +      database = "/var/lib/filebrowser/filebrowser.db";
> +      root = cfg.rootDir;
> +      inherit (cfg) address port;
> +    } // (optionalAttrs enableTls {
> +      cert = cfg.tlsCertificate;
> +      key = cfg.tlsCertificateKey;
> +    })
> +    // (optionalAttrs (cfg.baseUrl != null) { baseurl = cfg.baseUrl; })

optionalAttrs doesn't require sourounding brackets
