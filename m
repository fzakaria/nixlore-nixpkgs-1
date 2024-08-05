From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nawk: 20240422 -> 20240728
Date: Mon, 05 Aug 2024 07:53:03 +0000
Message-ID: <332084.rc1703691167@nixpkgs.nixlore.dev>
In-Reply-To: <332084.rc1703209756@nixpkgs.nixlore.dev>
References: <332084@nixpkgs.nixlore.dev> <332084.rc1703209756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332084#discussion_r1703691167
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nawk/package.nix b/pkgs/by-name/na/nawk/package.nix
> @@ -1,28 +1,19 @@
> [...]
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
>  
> -  nativeBuildInputs = [
> -    bison
> -    installShellFiles
> -  ];
> +  nativeBuildInputs = [ bison installShellFiles ];

* If `bison` is not in `nativeBuildInputs` the build fails with `bison command not found`
* If `installShellFiles` is not in `nativeBuildInputs` the nixf-tidy check fails due to unused import
