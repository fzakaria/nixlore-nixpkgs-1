From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quantum-espresso: 6.6 -> 7.2
Date: Wed, 29 Nov 2023 10:24:17 +0000
Message-ID: <270650.rc1409071414@nixpkgs.nixlore.dev>
In-Reply-To: <270650.patch.50fc2bfb8bbb@nixpkgs.nixlore.dev>
References: <270650@nixpkgs.nixlore.dev> <270650.patch.50fc2bfb8bbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270650#discussion_r1409071414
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

I think you leave it at `fetchFromGitLab`. The moment you add `fetchSubmodules`, `fetchgit` is automatically used as a backend: https://github.com/NixOS/nixpkgs/blob/af69bf31f1952ce944dfacf541d3b4bef9faed78/pkgs/build-support/fetchgitlab/default.nix#L16
