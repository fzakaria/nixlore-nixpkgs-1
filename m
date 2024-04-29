From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] githooks: init at 3.0.1
Date: Mon, 29 Apr 2024 07:28:05 +0000
Message-ID: <306125.rc1582638965@nixpkgs.nixlore.dev>
In-Reply-To: <306125.rc1575897009@nixpkgs.nixlore.dev>
References: <306125@nixpkgs.nixlore.dev> <306125.rc1575897009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306125#discussion_r1582638965
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/githooks/package.nix b/pkgs/by-name/gi/githooks/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ldflags = [
> +    "-s" # Disable symbole table.
> +    "-w" # Disable DWARF generation.
> +  ];
> +
> +  tags = ["package_manager_enabled"];
> +
> +  doCheck = false;

@Aleksanaa Is doCheck for testing the package or testing Githooks?
If it needs tests, than jeah it needs more dependencies, `git-lfs` is optional etc. I have only containerized integrations tests and 
Go unit tests (but only few which is not of much use I guess), I added running the tests in my last commit.

Is it possible to depend on `docker/podman` but only for the tests? I tried adding `podman` to the function input and `nativeCheckInputs = [podman]`, which did not work for the tests. However so far I guess this should be fine.

Also I discovered some wrong build stuff in `git-town` (wrong regex) which I need to report.
