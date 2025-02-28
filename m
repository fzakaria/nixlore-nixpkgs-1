From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] part-db: init at 1.14.5
Date: Fri, 28 Feb 2025 17:16:45 +0000
Message-ID: <365249.rc1975758513@nixpkgs.nixlore.dev>
In-Reply-To: <365249.patch.c4568961089f@nixpkgs.nixlore.dev>
References: <365249@nixpkgs.nixlore.dev> <365249.patch.c4568961089f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365249#discussion_r1975758513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/part-db.nix b/nixos/modules/services/web-apps/part-db.nix
> @@ -0,0 +1,247 @@
> [...]
> +        isSystemUser = true;
> +      };
> +
> +      services = {
> +        phpfpm.pools.part-db = {
> +          user = "part-db";
> +          group = "part-db";
> +          phpPackage = phpEnv;

Shouldn't we take this from the phpPackage option?
