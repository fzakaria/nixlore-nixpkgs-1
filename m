From: "YBeaugnon" <YBeaugnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.oslo-log: Use a hook to run stestr tests
Date: Sun, 28 Jan 2024 19:10:33 +0000
Message-ID: <284113.rc1468921606@nixpkgs.nixlore.dev>
In-Reply-To: <284113.rc1468876176@nixpkgs.nixlore.dev>
References: <284113@nixpkgs.nixlore.dev> <284113.rc1468876176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284113#discussion_r1468921606
X-GitHub-Login: YBeaugnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openstacksdk/tests.nix b/pkgs/development/python-modules/openstacksdk/tests.nix
> @@ -34,31 +34,28 @@ buildPythonPackage {
> [...]
> -    openstack.tests.unit.test_stats.TestStats.test_list_projects
> -    openstack.tests.unit.test_stats.TestStats.test_projects
> -    openstack.tests.unit.test_stats.TestStats.test_servers
> -    openstack.tests.unit.test_stats.TestStats.test_servers_no_detail
> -    openstack.tests.unit.test_stats.TestStats.test_timeout
> -    ")
> -  '';
> +  disabledTests = (lib.optional stdenv.isAarch64 [

This should be fixed, i also added/update the name of some tests to ignore since those where already failing.
