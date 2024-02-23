From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.autobahn: fix tests
Date: Fri, 23 Feb 2024 23:47:25 +0000
Message-ID: <290981.rc1501274882@nixpkgs.nixlore.dev>
In-Reply-To: <290981.rc1501268875@nixpkgs.nixlore.dev>
References: <290981@nixpkgs.nixlore.dev> <290981.rc1501268875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290981#discussion_r1501274882
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11600,6 +11600,16 @@ self: super: with self; {
>  
>    pytest-asyncio = callPackage ../development/python-modules/pytest-asyncio { };
>  
> +  pytest-asyncio_0_21 = pytest-asyncio.overridePythonAttrs (old: rec {

We might have to. The upstream issue makes it sound like autobahn isn't the only reverse dependency affected.
