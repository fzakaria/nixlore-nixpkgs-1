From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quantum-espresso: 6.6 -> 7.2
Date: Thu, 30 Nov 2023 12:39:35 +0000
Message-ID: <270650.rc1410616426@nixpkgs.nixlore.dev>
In-Reply-To: <270650.rc1409071414@nixpkgs.nixlore.dev>
References: <270650@nixpkgs.nixlore.dev> <270650.rc1409071414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270650#discussion_r1410616426
X-GitHub-Login: markuskowa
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

Something seems to be badly broken here. I get a different hash every time I run it. Whatever is fetched here with `fetchgit` is not reproducible.

Maybe pulling the release tarball with `fetchurl` is a better option in this case?
(e.g. https://gitlab.com/QEF/q-e/-/archive/qe-7.2/q-e-qe-7.2.tar.gz)
