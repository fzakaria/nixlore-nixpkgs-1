From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kopia: add shell completion scripts
Date: Fri, 06 Dec 2024 05:14:24 +0000
Message-ID: <360216.rc1872619212@nixpkgs.nixlore.dev>
In-Reply-To: <360216.patch.c2ef9474675e@nixpkgs.nixlore.dev>
References: <360216@nixpkgs.nixlore.dev> <360216.patch.c2ef9474675e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360216#discussion_r1872619212
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kopia/package.nix b/pkgs/by-name/ko/kopia/package.nix
> @@ -22,6 +22,14 @@ buildGoModule rec {
>      "-X github.com/kopia/kopia/repo.BuildInfo=${src.rev}"
>    ];
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = lib.optionals stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
