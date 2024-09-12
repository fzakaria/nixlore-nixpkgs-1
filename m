From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoprism: 231011-63f708417 -> 231128-f48ff16ef
Date: Thu, 12 Sep 2024 20:47:47 +0000
Message-ID: <278698.rc1757561337@nixpkgs.nixlore.dev>
In-Reply-To: <278698.patch.2c86e5321c8d@nixpkgs.nixlore.dev>
References: <278698@nixpkgs.nixlore.dev> <278698.patch.2c86e5321c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278698#discussion_r1757561337
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -104,6 +104,7 @@ in
>          StateDirectory = "photoprism";
>          WorkingDirectory = "/var/lib/photoprism";
>          RuntimeDirectory = "photoprism";
> +        ReadWritePaths = [ cfg.originalsPath cfg.importPath cfg.storagePath ];

`cfg.importPath` doesn’t necessarily work here as it may be just a relative path.
