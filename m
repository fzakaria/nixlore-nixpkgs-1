From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ward: fix broken build
Date: Sun, 28 Apr 2024 07:51:36 +0000
Message-ID: <307318.rc1582051823@nixpkgs.nixlore.dev>
In-Reply-To: <307318.patch.0c4c781bec8f@nixpkgs.nixlore.dev>
References: <307318@nixpkgs.nixlore.dev> <307318.patch.0c4c781bec8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307318#discussion_r1582051823
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ward/default.nix b/pkgs/development/python-modules/ward/default.nix
> @@ -36,7 +36,15 @@ buildPythonPackage rec {
>      rich
>      tomli
>      pprintpp
> -    cucumber-tag-expressions
> +    (cucumber-tag-expressions.overridePythonAttrs (_: rec {

We can't override version for modules. if possible the constraint of  `cucumber-tag-expressions` could be relaxed.

Otherwise we have to wait for upstream: https://github.com/darrenburns/ward/issues/380
