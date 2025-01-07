From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Tue, 07 Jan 2025 22:05:18 +0000
Message-ID: <369283.rc1906095778@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1905308466@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1905308466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1906095778
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/typst-packages/cetz.nix b/pkgs/development/typst-packages/cetz.nix
> @@ -0,0 +1,46 @@
> [...]
> +    perl
> +  ];
> +
> +  prePatch = ''
> +    patchShebangs --build scripts/package
> +  '';
> +
> +  buildPhase = ''

For `buildPhase`? Mind if I ask why? Is it to make sure build injection from dependent packages still work?
