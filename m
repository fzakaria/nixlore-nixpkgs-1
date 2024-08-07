From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers: add phanirithvij, init distrobox-tui, gh-i, gitcs, go-mtree, gup
Date: Wed, 07 Aug 2024 11:45:27 +0000
Message-ID: <332765.rc1706860801@nixpkgs.nixlore.dev>
In-Reply-To: <332765@nixpkgs.nixlore.dev>
References: <332765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332765#discussion_r1706860801
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-mtree/package.nix b/pkgs/by-name/go/go-mtree/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-MDX16z4H1fyuV5atEsZHReJyvC+MRdeA54DORCFtpqI=";
> +  };
> +
> +  vendorHash = null;
> +
> +  # tests fail with nix due to ro file system
> +  doCheck = false;

We can skip only the failing test:

```suggestion
  # tests fail with nix due to ro file system
  checkFlags = [
    "-skip=^TestXattr$"
  ];

```
