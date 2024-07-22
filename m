From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parmetis: use github/KarypisLab/ParMETIS as source
Date: Mon, 22 Jul 2024 09:20:52 +0000
Message-ID: <329102.rc1686244705@nixpkgs.nixlore.dev>
In-Reply-To: <329102.rc1686236396@nixpkgs.nixlore.dev>
References: <329102@nixpkgs.nixlore.dev> <329102.rc1686236396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329102#discussion_r1686244705
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parmetis/package.nix b/pkgs/by-name/pa/parmetis/package.nix
> @@ -1,21 +1,25 @@
> [...]
> +    hash = "sha256-8tmiMbfPl/H+5ujJZjET6/bCQNQH08EYxVs2M9a+bl8=";
>    };
>  
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ mpi ];
>  
> +  enableParallelBuilding = true;
> +

It would be nice to include `ninja` in `nativeBuildInputs` for faster builds, though, if it works.
