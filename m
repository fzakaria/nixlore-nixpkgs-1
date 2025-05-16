From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.cirq: 1.4.1-unstable-2024-09-21 -> 1.5.0
Date: Fri, 16 May 2025 21:29:38 +0000
Message-ID: <407718.rc2093696582@nixpkgs.nixlore.dev>
In-Reply-To: <407718.patch.ba1bad39d82f@nixpkgs.nixlore.dev>
References: <407718@nixpkgs.nixlore.dev> <407718.patch.ba1bad39d82f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407718#discussion_r2093696582
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cirq-rigetti/default.nix b/pkgs/development/python-modules/cirq-rigetti/default.nix
> @@ -1,46 +1,41 @@
> [...]
> -  pythonRelaxDeps = [ "pyquil" ];
> +  disabled = (python.pythonVersion != "3.12");
>  
> -  postPatch = ''
> -    # Remove outdated test
> -    rm cirq_rigetti/service_test.py
> -  '';
> +  src = fetchPypi {

What's wrong with using https://github.com/quantumlib/Cirq/tree/v1.5.0/cirq-rigetti?
