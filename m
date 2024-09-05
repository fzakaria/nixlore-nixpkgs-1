From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rising: patch for python 3.12
Date: Thu, 05 Sep 2024 20:16:56 +0000
Message-ID: <339178.rc1746109499@nixpkgs.nixlore.dev>
In-Reply-To: <339178.patch.b59af8aadf76@nixpkgs.nixlore.dev>
References: <339178@nixpkgs.nixlore.dev> <339178.patch.b59af8aadf76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339178#discussion_r1746109499
X-GitHub-Login: NickCao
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

A better fix is to use packaged versioneer, as in `pkgs/development/python-modules/skein/default.nix`
