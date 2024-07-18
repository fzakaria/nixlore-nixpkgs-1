From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Python venv creation
Date: Thu, 18 Jul 2024 09:50:47 +0000
Message-ID: <326094.rc1682552532@nixpkgs.nixlore.dev>
In-Reply-To: <326094.patch.2472acfa2b23@nixpkgs.nixlore.dev>
References: <326094@nixpkgs.nixlore.dev> <326094.patch.2472acfa2b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326094#discussion_r1682552532
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
> @@ -38,14 +38,22 @@ let
> [...]
> +          ${pythonVirtualEnv.interpreter} -m virtualenv --system-site-packages --symlinks --no-seed $out
> +        '';
> +        interpreter = "${env}/bin/${python.executable}";
> +        is_venv = "False";
> +        is_nixenv = "True";
> +        is_virtualenv = "True";
> +      };
> +    } // lib.optionalAttrs (!python.isPyPy) {

Is it intentional that you repeat line 41 here? Could be one block
