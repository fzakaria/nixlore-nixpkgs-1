From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers: add phanirithvij, init distrobox-tui, gh-i, gitcs, go-mtree, gup
Date: Wed, 07 Aug 2024 11:46:06 +0000
Message-ID: <332765.rc1706861598@nixpkgs.nixlore.dev>
In-Reply-To: <332765@nixpkgs.nixlore.dev>
References: <332765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332765#discussion_r1706861598
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-mtree/package.nix b/pkgs/by-name/go/go-mtree/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  # tests fail with nix due to ro file system
> +  doCheck = false;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];

```suggestion
  ldflags = [
    "-s"
    "-X main.Version=${version}"
  ];
```

Maybe check if the other packages expect version injection as well.
