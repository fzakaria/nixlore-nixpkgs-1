From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pyopenssl: 24.3.0 -> 25.0.0
Date: Sun, 23 Feb 2025 07:24:47 +0000
Message-ID: <383868.rc1966693122@nixpkgs.nixlore.dev>
In-Reply-To: <383868.rc1966658982@nixpkgs.nixlore.dev>
References: <383868@nixpkgs.nixlore.dev> <383868.rc1966658982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383868#discussion_r1966693122
X-GitHub-Login: lblasc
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

I've added the fix for google-cloud-sdk in a separate commit. The patch won't apply on older versions of pyopenssl so I suggest merging everything together. Thank you for the review!
