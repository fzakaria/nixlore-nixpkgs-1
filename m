From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.webassets: drop nose dependency
Date: Thu, 22 Aug 2024 14:12:11 +0000
Message-ID: <334483.rc1727141196@nixpkgs.nixlore.dev>
In-Reply-To: <334483.patch.e6e41601cb00@nixpkgs.nixlore.dev>
References: <334483@nixpkgs.nixlore.dev> <334483.patch.e6e41601cb00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334483#discussion_r1727141196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/webassets/default.nix b/pkgs/development/python-modules/webassets/default.nix
> @@ -2,40 +2,66 @@
> [...]
> +  postPatch = ''
> +    # Fix thread attribute "isAlive"
> +    substituteInPlace tests/test_script.py \
> +      --replace-fail "isAlive" "is_alive"
> +  '';
> +
> +  disabledTestPaths = [
> +    "tests/test_filters.py" # no module "distutils"

Did you try adding setuptools?
