From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pbr: 6.0.0 -> 6.1.0
Date: Thu, 12 Sep 2024 19:13:56 +0000
Message-ID: <338653.rc1757441267@nixpkgs.nixlore.dev>
In-Reply-To: <338653.rc1740743136@nixpkgs.nixlore.dev>
References: <338653@nixpkgs.nixlore.dev> <338653.rc1740743136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338653#discussion_r1757441267
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pbr/default.nix b/pkgs/development/python-modules/pbr/default.nix
> @@ -8,15 +8,19 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    setuptools # for pkg_resources
> +  ];
>  
>    # check in passthru.tests.pytest to escape infinite recursion with fixtures
>    doCheck = false;

Unfortunately, I didn't manage to fix the 2 failings tests working (they were failing since a long time ago).

I added them to the stestr exclusion list.
