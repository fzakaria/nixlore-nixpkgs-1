From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Python venv creation
Date: Thu, 18 Jul 2024 09:49:48 +0000
Message-ID: <326094.rc1682551020@nixpkgs.nixlore.dev>
In-Reply-To: <326094.patch.2472acfa2b23@nixpkgs.nixlore.dev>
References: <326094@nixpkgs.nixlore.dev> <326094.patch.2472acfa2b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326094#discussion_r1682551020
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
> @@ -61,27 +69,48 @@ let
> [...]
> +          ${python.interpreter} -m venv --system-site-packages --symlinks --without-pip $out
> +        '';
> +        interpreter = "${env}/bin/${python.executable}";
> +        is_venv = "True";
> +        is_nixenv = "False";
> +        is_virtualenv = "False";
> +      };
> +    } // lib.optionalAttrs (python.pythonAtLeast "3.8" && (!python.isPyPy)) {

Is it intentional that you repeat line 41 here? Could be one block

Also a comment why it needs to be at least python 3.8 would be nice.
The current comments around pypy executables is already quite confusing when it's in a block that doesn't support pypy anyway.
