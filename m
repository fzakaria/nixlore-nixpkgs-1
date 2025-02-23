From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pyopenssl: 24.3.0 -> 25.0.0
Date: Sun, 23 Feb 2025 03:18:51 +0000
Message-ID: <383868.rc1966658982@nixpkgs.nixlore.dev>
In-Reply-To: <383868.patch.986e8a7c6f9d@nixpkgs.nixlore.dev>
References: <383868@nixpkgs.nixlore.dev> <383868.patch.986e8a7c6f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383868#discussion_r1966658982
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopenssl/default.nix b/pkgs/development/python-modules/pyopenssl/default.nix
> @@ -31,6 +32,12 @@ buildPythonPackage rec {
>      "doc"
>    ];
>  
> +  patches = [
> +    # fix for oauth2client used by google-cloud-sdk
> +    # see: https://github.com/googleapis/google-api-python-client/issues/2554
> +    ./revert-1374-Remove-APIs-that-have-been-deprecated-for-a-year.patch

:-1: Please fix that in google-cloud-sdk using `packageOverrides`.
