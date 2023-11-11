From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Sat, 11 Nov 2023 12:36:10 +0000
Message-ID: <266099.rc1390219079@nixpkgs.nixlore.dev>
In-Reply-To: <266099.rc1387391279@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.rc1387391279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1390219079
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glfw/default.nix b/pkgs/development/python-modules/glfw/default.nix
> @@ -20,9 +20,8 @@ buildPythonPackage rec {
>    };
>  
>    # Patch path to GLFW shared object
> -  patches = [ ./search-path.patch ];
> -
>    postPatch = ''
> +    sed -i "255s/_get_library_search_paths()/\['@GLFW@'\]/" glfw/library.py

Any suggestions? I specify line number because I don't want to replace the function definition.
