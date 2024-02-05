From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parsedmarc: fix and switch to OpenSearch
Date: Mon, 05 Feb 2024 12:22:43 +0000
Message-ID: <285840.rc1478119864@nixpkgs.nixlore.dev>
In-Reply-To: <285840.rc1476790910@nixpkgs.nixlore.dev>
References: <285840@nixpkgs.nixlore.dev> <285840.rc1476790910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285840#discussion_r1478119864
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
> @@ -1,3 +1,24 @@
> +{ pythonPackages }:
> +let
> +  packages = pythonPackages.overrideScope (final: prev: {

If so, we can never package multiple versions of the same python module, but this is at least already done for django. Overriding is also already done in other python modules. Overriding in the NixOS module is really bad for maintainability. Doing it in `all-packages.nix` (which isn't even used, currently) would be even worse. I would rather move it out of `pythonPackages` if so. No other package depends on parsedmarc - it's only used by the NixOS module.

However, I'm very doubtful this is even a real concern. In reality, you wouldn't be able to have your project depend on both parsedmarc and the latest version of elasticsearch at the same time, since parsedmarc restricts the version to the one I'm pinning here. Since elasticsearch has changed enough that parsedmarc is now broken with the latest version, any other module targeting the same version of it would likely also be broken the same way. So, in essence we would be optimizing for the opportunity of building broken environments.
