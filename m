From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.autobahn: fix tests
Date: Fri, 23 Feb 2024 23:31:39 +0000
Message-ID: <290981.rc1501268875@nixpkgs.nixlore.dev>
In-Reply-To: <290981.patch.921f8cf974d5@nixpkgs.nixlore.dev>
References: <290981@nixpkgs.nixlore.dev> <290981.patch.921f8cf974d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290981#discussion_r1501268875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11600,6 +11600,16 @@ self: super: with self; {
>  
>    pytest-asyncio = callPackage ../development/python-modules/pytest-asyncio { };
>  
> +  pytest-asyncio_0_21 = pytest-asyncio.overridePythonAttrs (old: rec {

Do we expect this to be used by more than autobahn? if not we might as well make it local for autobahn since it is only used in checkInputs
