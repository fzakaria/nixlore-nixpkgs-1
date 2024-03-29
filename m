From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.annoy: refactor
Date: Fri, 29 Mar 2024 14:12:57 +0000
Message-ID: <299997.rc1544560925@nixpkgs.nixlore.dev>
In-Reply-To: <299997.patch.ae2196c3cf63@nixpkgs.nixlore.dev>
References: <299997@nixpkgs.nixlore.dev> <299997.patch.ae2196c3cf63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299997#discussion_r1544560925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/annoy/default.nix b/pkgs/development/python-modules/annoy/default.nix
> @@ -18,12 +20,22 @@ buildPythonPackage rec {
>      hash = "sha256-nL/r7+Cl+EPropxr5MhNYB9PQa1N7QSG8biMOwdznBU=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail "'nose>=1.0'" ""

Isn't pynose providing this?
