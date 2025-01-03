From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Fri, 03 Jan 2025 18:30:22 +0000
Message-ID: <369283.rc1902057143@nixpkgs.nixlore.dev>
In-Reply-To: <369283.r2529521597@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.r2529521597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1902057143
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/typst-packages/cetz.nix b/pkgs/development/typst-packages/cetz.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeBuildInputs = [
> +    just
> +    file
> +    perl
> +  ];
> +
> +  prePatch = ''
> +    patchShebangs scripts/package

```suggestion
    patchShebangs --build scripts/package
```
Also ensure that all interpreters have been added to `nativeBuildInputs`.
