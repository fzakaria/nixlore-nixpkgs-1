From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quantum-espresso: 6.6 -> 7.2
Date: Mon, 04 Dec 2023 13:25:25 +0000
Message-ID: <270650.rc1413869263@nixpkgs.nixlore.dev>
In-Reply-To: <270650.rc1409071414@nixpkgs.nixlore.dev>
References: <270650@nixpkgs.nixlore.dev> <270650.rc1409071414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270650#discussion_r1413869263
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/quantum-espresso/default.nix b/pkgs/applications/science/chemistry/quantum-espresso/default.nix
> @@ -1,41 +1,80 @@
> [...]
> -    repo = "q-e";
> -    rev = "qe-${version}";
> -    sha256 = "1mkfmw0fq1dabplzdn6v1abhw0ds55gzlvbx3a9brv493whk21yp";
> -  };
> -
> -  passthru = {
> -    inherit mpi;
> +  # Fetch submodule dependencies. The git tag for the release can not be used

Uff, that is bad :/ I'm trying right now with the release tarball. Unfortunately all Git submodules are missing, which was the original reason to use the fetchgit fetcher ... I guess I will try to place them manually then ... :(
