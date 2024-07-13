From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.expiringdict: Python 3.12 compatibility
Date: Sat, 13 Jul 2024 13:03:01 +0000
Message-ID: <326665.rc1676822956@nixpkgs.nixlore.dev>
In-Reply-To: <326665.rc1676766642@nixpkgs.nixlore.dev>
References: <326665@nixpkgs.nixlore.dev> <326665.rc1676766642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326665#discussion_r1676822956
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/expiringdict/default.nix b/pkgs/development/python-modules/expiringdict/default.nix
> @@ -23,20 +22,26 @@ buildPythonPackage rec {
>      hash = "sha256-vRhJSHIqc51I+s/wndtfANM44CKW3QS1iajqyoSBf0I=";
>    };
>  
> +  patches = [
> +    # apply mailgun/expiringdict#49 to address NixOS/nixpkgs#326513
> +    (fetchpatch {
> +      url = "https://github.com/mailgun/expiringdict/commits/1c0f82232d20f8b3b31c9269a4d0e9510c1721a6.patch";

Thanks, I originally had `/pull/49/commits/` then noticed that redirects but didn’t edit it fully. Also just found #240141.
