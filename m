From: "ucodery" <ucodery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.awsiotsdk: patch in correct version string
Date: Sat, 29 Mar 2025 04:11:55 +0000
Message-ID: <394143.rc2019695759@nixpkgs.nixlore.dev>
In-Reply-To: <394143.rc2019647099@nixpkgs.nixlore.dev>
References: <394143@nixpkgs.nixlore.dev> <394143.rc2019647099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394143#discussion_r2019695759
X-GitHub-Login: ucodery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awsiotsdk/default.nix b/pkgs/development/python-modules/awsiotsdk/default.nix
> @@ -23,6 +23,10 @@ buildPythonPackage rec {
>      hash = "sha256-vqx/OgQ/hgH6ULBI1I9+fD4CswQZDzfdNlhImbnQiKg=";
>    };
>  
> +  patchPhase = ''
> +    sed -i "/^__version__ =/c __version__ = ${"'${version}'"}" awsiot/__init__.py

Ah, thanks! That makes way more sense!
