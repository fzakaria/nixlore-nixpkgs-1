From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-allauth: 0.60.0 -> 0.61.1
Date: Tue, 05 Mar 2024 22:27:00 +0000
Message-ID: <293593.rc1513574191@nixpkgs.nixlore.dev>
In-Reply-To: <293593.patch.5a4abe8f77eb@nixpkgs.nixlore.dev>
References: <293593@nixpkgs.nixlore.dev> <293593.patch.5a4abe8f77eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293593#discussion_r1513574191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dj-rest-auth/default.nix b/pkgs/development/python-modules/dj-rest-auth/default.nix
> @@ -26,6 +27,14 @@ buildPythonPackage rec {
>      hash = "sha256-TqeNpxXn+v89fEiJ4AVNhp8blCfYQKFQfYmZ6/QlRbQ=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "disable-email-confirmation-ratelimit-in-tests-to-support-new-allauth.patch";
> +      url = "https://github.com/iMerica/dj-rest-auth/pull/597.patch";

```suggestion
      url = "https://github.com/iMerica/dj-rest-auth/commit/c8f19e18a93f4959da875f9c5cdd32f7d9363bba.patch";
```
in case there are any review comments, we don't want to invalidate the hash
