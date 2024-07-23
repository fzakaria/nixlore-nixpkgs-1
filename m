From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datalad: 1.0.2 -> 1.1.1, add tests
Date: Tue, 23 Jul 2024 21:59:30 +0000
Message-ID: <329398.rc1688773638@nixpkgs.nixlore.dev>
In-Reply-To: <329398.patch.9e885bb15bef@nixpkgs.nixlore.dev>
References: <329398@nixpkgs.nixlore.dev> <329398.patch.9e885bb15bef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329398#discussion_r1688773638
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/datalad/default.nix b/pkgs/applications/version-management/datalad/default.nix
> @@ -1,68 +1,86 @@
> [...]
> +  nativeBuildInputs = [
> +    installShellFiles
> +    git
> +  ];
> +
> +  build-system = [ python3.pkgs.setuptools ];
> +
> +  dependencies =

I think we need to switch dependencies. They've changed them a lot: https://github.com/datalad/datalad/blob/c399b0e0cfcedef5b4c77fb14069fcf0a428b54c/setup.py#L25-L75
