From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Tue, 30 Jul 2024 22:06:08 +0000
Message-ID: <325541.rc1697655995@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1695170284@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1695170284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1697655995
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -0,0 +1,421 @@
> [...]
> +        "postgresql.service"
> +        "weblate-postgresql-setup.service"
> +      ];
> +      inherit environment;
> +      path = weblatePath;
> +      serviceConfig = {
> +        Type = "oneshot";
> +        # WorkingDirectory = finalPackage;

Apparently not. I'll remove the commented code. I also just checked, `StateDir` is required actually because `migrate` creates directories.
