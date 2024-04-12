From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Fri, 12 Apr 2024 09:17:23 +0000
Message-ID: <296461.rc1562284740@nixpkgs.nixlore.dev>
In-Reply-To: <296461.patch.b94894662332@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.patch.b94894662332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1562284740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libmambapy/default.nix b/pkgs/development/python-modules/libmambapy/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  buildPhase = ''
> +    ninjaBuildPhase
> +    cp -r libmambapy ../libmambapy
> +    cd ../libmambapy
> +    pypaBuildPhase
> +  '';
> +
> +  pythonPath = [

We probably want to use propagatedBuildInputs instead
