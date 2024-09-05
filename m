From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rising: patch for python 3.12
Date: Thu, 05 Sep 2024 23:22:16 +0000
Message-ID: <339178.rc1746299676@nixpkgs.nixlore.dev>
In-Reply-To: <339178.rc1746109499@nixpkgs.nixlore.dev>
References: <339178@nixpkgs.nixlore.dev> <339178.rc1746109499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339178#discussion_r1746299676
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rising/default.nix b/pkgs/development/python-modules/rising/default.nix
> @@ -31,6 +31,13 @@ buildPythonPackage rec {
> [...]
>  
> +  # Patch Python 3.12 incompatibilities in versioneer.py.
> +  postPatch = ''
> +    substituteInPlace versioneer.py \
> +      --replace-fail SafeConfigParser ConfigParser \
> +      --replace-fail readfp read_file
> +  '';
> +

Indeed, thanks.
I changed it.
