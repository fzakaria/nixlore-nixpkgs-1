From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311Packages.hacking: 6.1.0 -> 7.0.0
Date: Mon, 26 Aug 2024 18:59:35 +0000
Message-ID: <337223.rc1731680366@nixpkgs.nixlore.dev>
In-Reply-To: <337223.rc1730434792@nixpkgs.nixlore.dev>
References: <337223@nixpkgs.nixlore.dev> <337223.rc1730434792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337223#discussion_r1731680366
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oslo-utils/default.nix b/pkgs/development/python-modules/oslo-utils/default.nix
> @@ -79,6 +79,10 @@ buildPythonPackage rec {
>      stestr run -e <(echo "
>        oslo_utils.tests.test_netutils.NetworkUtilsTest.test_is_valid_ip
>        oslo_utils.tests.test_netutils.NetworkUtilsTest.test_is_valid_ipv4
> +      # These tests require qemu-img and mkisofs

Added qemu to nativeCheckInputs and remove these tests from stestr exclusion list
