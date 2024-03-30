From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.annoy: refactor
Date: Sat, 30 Mar 2024 09:31:24 +0000
Message-ID: <299997.rc1545257090@nixpkgs.nixlore.dev>
In-Reply-To: <299997.rc1544560925@nixpkgs.nixlore.dev>
References: <299997@nixpkgs.nixlore.dev> <299997.rc1544560925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299997#discussion_r1545257090
X-GitHub-Login: fabaff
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

No sure, what the issue is as `pythonRemoveDeps` can also not handle it.
