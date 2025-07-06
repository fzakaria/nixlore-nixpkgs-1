From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sqlite-vec: init at 0.1.6
Date: Sun, 06 Jul 2025 20:35:03 +0000
Message-ID: <420393.rc2188585837@nixpkgs.nixlore.dev>
In-Reply-To: <420393.rc2188545611@nixpkgs.nixlore.dev>
References: <420393@nixpkgs.nixlore.dev> <420393.rc2188545611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420393#discussion_r2188585837
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlite-vec/default.nix b/pkgs/development/python-modules/sqlite-vec/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  # Install all the missing build files and a test
> +  postPatch = ''
> +    cp -rf ${./files}/* .
> +    chmod u+w -R sqlite_vec/
> +    mv extra_init.py sqlite_vec/
> +    substituteInPlace sqlite_vec/__init__.py \
> +      --replace "@libpath@" "${lib.getLib sqlite-vec-c}/lib/"

Done and pushed
