From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.stdenv: Easier to override `stdenv`
Date: Mon, 21 Oct 2024 18:50:57 +0000
Message-ID: <336837.rc1809335618@nixpkgs.nixlore.dev>
In-Reply-To: <336837.patch.76d0f11fa296@nixpkgs.nixlore.dev>
References: <336837@nixpkgs.nixlore.dev> <336837.patch.76d0f11fa296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336837#discussion_r1809335618
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
> @@ -8,13 +12,15 @@
> [...]
> -  earlierPkgs = stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages;
> +  earlyPkgs = if stdenvHasBootPackages then stdenv.__bootPackages.stdenv.__bootPackages else pkgs;
> +  earlierPkgs = if stdenvHasBootPackages then stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages else pkgs;
>    # use a early stdenv so when hacking on stdenv this test can be run quickly
> -  bootStdenv = stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv;
> -  pkgsStructured = import pkgs.path { config = { structuredAttrsByDefault = true; }; inherit (stdenv.hostPlatform) system; };
> -  bootStdenvStructuredAttrsByDefault = pkgsStructured.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv;
> +  bootStdenv = if stdenvHasBootPackages then stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv else stdenv;

Seaprate pr should make it so we use `longestValidPathPrefix` and `attrByPath` here to support darwin
