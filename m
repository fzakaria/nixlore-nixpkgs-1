From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] container-diff: init at 0.19.0
Date: Wed, 06 Mar 2024 12:39:13 +0000
Message-ID: <293497.rc1514398473@nixpkgs.nixlore.dev>
In-Reply-To: <293497.patch.4b30fe00b6ef@nixpkgs.nixlore.dev>
References: <293497@nixpkgs.nixlore.dev> <293497.patch.4b30fe00b6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293497#discussion_r1514398473
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/container-diff/package.nix b/pkgs/by-name/co/container-diff/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ldflags = [
> +    "-s" "-w"
> +    "-X github.com/GoogleContainerTools/container-diff/pkg/version.version=${version}"
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  doCheck = false; # uses network

Are there particular tests that use the network - could some be run with a subset disabled used `disabledTests`?
