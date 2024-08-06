From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parmetis: use github/KarypisLab/ParMETIS as source
Date: Tue, 06 Aug 2024 12:11:06 +0000
Message-ID: <329102.rc1705425861@nixpkgs.nixlore.dev>
In-Reply-To: <329102.rc1705384131@nixpkgs.nixlore.dev>
References: <329102@nixpkgs.nixlore.dev> <329102.rc1705384131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329102#discussion_r1705425861
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parmetis/package.nix b/pkgs/by-name/pa/parmetis/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  configurePhase = ''
> +    tar xvf ${metis.src}
> +    mv metis-* metis
> +    make config metis_path=metis gklib_path=metis/GKlib prefix=$out
> +  '';
> +
> +  meta = with lib; {
> +    description = "MPI-based parallel library that implements a variety of algorithms for partitioning unstructured graphs, meshes, and for computing fill-reducing orderings of sparse matrices";

I’d prefer to cut “that implements a variety of algorithms” so that some description of what the package actually does is retained…
