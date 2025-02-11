From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] charmcraft: 3.2.2 -> 3.4.2
Date: Tue, 11 Feb 2025 21:27:50 +0000
Message-ID: <381233.rc1951632820@nixpkgs.nixlore.dev>
In-Reply-To: <381233.rc1951542004@nixpkgs.nixlore.dev>
References: <381233@nixpkgs.nixlore.dev> <381233.rc1951542004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381233#discussion_r1951632820
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-parts/default.nix b/pkgs/development/python-modules/craft-parts/default.nix
> @@ -94,6 +96,10 @@ buildPythonPackage rec {
>        "tests/unit/packages/test_apt_cache.py"
>        "tests/unit/packages/test_deb.py"
>        "tests/unit/packages/test_chisel.py"
> +      # Relies upon presence of java binaries
> +      "tests/unit/plugins/test_ant_plugin.py"
> +      "tests/unit/plugins/test_java_plugin.py"
> +      "tests/unit/plugins/test_maven_plugin.py"

Fair enough, I've added the packages and reduced this to just a single test that I don't think it makes sense to patch in order for it to work here.
