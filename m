From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: drop useless pytest-runner
Date: Mon, 23 Sep 2024 11:44:23 +0000
Message-ID: <328922.rc1771252718@nixpkgs.nixlore.dev>
In-Reply-To: <328922.rc1771199615@nixpkgs.nixlore.dev>
References: <328922@nixpkgs.nixlore.dev> <328922.rc1771199615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328922#discussion_r1771252718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -482,6 +482,7 @@ mapAliases ({
>    pytest-pep8 = pytestpep8; # added 2021-01-04
>    pytest-pep257 = throw "pytest-pep257 was removed, as the pep257 package was migrated into pycodestyle"; # added 2022-04-12
>    pytest-pythonpath = throw "pytest-pythonpath is obsolete as of pytest 7.0.0 and has been removed"; # added 2022-03-09
> +  pytest-runner = throw "pytest-runner has been removed as it uses deprecated features of setuptools and is deprecated by upstream"; # added 2024-09-15

Because we always add aliases for removed packages that have no version suffix. Otherwise users get an harder to debug undefined variable error.
