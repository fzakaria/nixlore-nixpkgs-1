From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.parsedmarc: add missing input
Date: Fri, 03 Nov 2023 04:41:49 +0000
Message-ID: <264305.rc1381156387@nixpkgs.nixlore.dev>
In-Reply-To: <264305.patch.037aa356fcd1@nixpkgs.nixlore.dev>
References: <264305@nixpkgs.nixlore.dev> <264305.patch.037aa356fcd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264305#discussion_r1381156387
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
> @@ -97,11 +94,11 @@ buildPythonPackage rec {
> [...]
> -  meta = {
> +  meta = with lib; {
>      changelog = "https://github.com/domainaware/parsedmarc/blob/master/CHANGELOG.md#${lib.replaceStrings [ "." ] [ "" ] version}";
>      description = "Python module and CLI utility for parsing DMARC reports";
>      homepage = "https://domainaware.github.io/parsedmarc/";
> -    maintainers = with lib.maintainers; [ talyz ];
> -    license = lib.licenses.asl20;
> +    maintainers = with maintainers; [ talyz ];

Nesting `with` is bad.
