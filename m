From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: drop poetry2nix
Date: Wed, 25 Oct 2023 13:34:13 +0000
Message-ID: <263308.rc1371773537@nixpkgs.nixlore.dev>
In-Reply-To: <263308.patch.3f2deb9e98a7@nixpkgs.nixlore.dev>
References: <263308@nixpkgs.nixlore.dev> <263308.patch.3f2deb9e98a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263308#discussion_r1371773537
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
> @@ -1,108 +1,56 @@
> [...]
> +    # aliases for backwards compatibility
> +    nixops-gcp = nixops-gce;
> +    nixops-virtd = nixops-libvirtd;
> +    nixopsvbox = nixops-vbox;
> +  };
> +
> +  # selector is a function mapping pythonPackages to a list of plugins
> +  # e.g. poetry.withPlugins (ps: with ps; [ poetry-plugin-up ])

```suggestion
  # e.g. nixops_unstable.withPlugins (ps: with ps; [ nixops-aws ])
```
