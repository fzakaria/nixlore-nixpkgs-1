From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.oslo-utils: disable failing tests
Date: Tue, 19 Mar 2024 10:13:53 +0000
Message-ID: <297135.rc1530078719@nixpkgs.nixlore.dev>
In-Reply-To: <297135.patch.500bb0c84245@nixpkgs.nixlore.dev>
References: <297135@nixpkgs.nixlore.dev> <297135.patch.500bb0c84245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297135#discussion_r1530078719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oslo-utils/default.nix b/pkgs/development/python-modules/oslo-utils/default.nix
> @@ -67,12 +67,21 @@ buildPythonPackage rec {
> [...]
> +    # https://bugs.launchpad.net/oslo.utils/+bug/2054134
> +    # netaddr default behaviour changed to be stricter
> +    "oslo_utils.tests.test_netutils.NetworkUtilsTest.test_is_valid_ip"
> +    "oslo_utils.tests.test_netutils.NetworkUtilsTest.test_is_valid_ipv4"
> +  ];
> +
> +  checkPhase = let
> +    disabled = lib.optionalString (lib.length disabledTests > 0) "-E '${lib.concatStringsSep "|" disabledTests}'";

```suggestion
    disabled = "-E '${lib.concatStringsSep "|" disabledTests}'";
```
I think we can just hardcode this
