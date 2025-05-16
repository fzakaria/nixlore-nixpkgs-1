From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.cirq: 1.4.1-unstable-2024-09-21 -> 1.5.0
Date: Fri, 16 May 2025 21:51:27 +0000
Message-ID: <407718.rc2093712915@nixpkgs.nixlore.dev>
In-Reply-To: <407718.rc2093697478@nixpkgs.nixlore.dev>
References: <407718@nixpkgs.nixlore.dev> <407718.rc2093697478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407718#discussion_r2093712915
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cirq-rigetti/default.nix b/pkgs/development/python-modules/cirq-rigetti/default.nix
> @@ -1,46 +1,41 @@
> [...]
> -  inherit (cirq-core) version src;
> -
> -  sourceRoot = "${src.name}/${pname}";
> +  version = "1.5.0";
> +  format = "wheel";
>  
> -  pythonRelaxDeps = [ "pyquil" ];
> +  disabled = (python.pythonVersion != "3.12");

I couldn't think of `pythonAtLeast` to save my life. Thank you.

I'm basing this restriction on their release notes.
