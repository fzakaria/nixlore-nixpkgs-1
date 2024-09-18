From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud30: init at 30.0.0; nextcloud30Packages: init
Date: Wed, 18 Sep 2024 18:39:18 +0000
Message-ID: <342521.rc1765536441@nixpkgs.nixlore.dev>
In-Reply-To: <342521.patch.a55948a786d4@nixpkgs.nixlore.dev>
References: <342521@nixpkgs.nixlore.dev> <342521.patch.a55948a786d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342521#discussion_r1765536441
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
> @@ -1,46 +1,60 @@
> [...]
> -    };
> +      src = fetchurl {
> +        url = "https://download.nextcloud.com/server/releases/${pname}-${version}.tar.bz2";
> +        inherit hash;
> +      };
> +
> +      passthru = {
> +        tests = nixosTests.nextcloud;

It would be nice to have this only be the tests with the appropriate major version suffix, but I can make that change in a separate PR.
