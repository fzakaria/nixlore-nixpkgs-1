From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: Fix cross for most versions
Date: Fri, 08 Nov 2024 20:00:01 +0000
Message-ID: <353952.rc1835000169@nixpkgs.nixlore.dev>
In-Reply-To: <353952.rc1832129304@nixpkgs.nixlore.dev>
References: <353952@nixpkgs.nixlore.dev> <353952.rc1832129304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353952#discussion_r1835000169
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -59,9 +60,9 @@
> [...]
>    openjfx_jdk ?
>      {
> -      "17" = openjfx17;
> -      "21" = openjfx21;
> -      "23" = openjfx23;
> +      "17" = openjfx17.__spliced.buildBuild or openjfx17;
> +      "21" = openjfx21.__spliced.buildBuild or openjfx21;
> +      "23" = openjfx23.__spliced.buildBuild or openjfx23;

Removed the left side of the or
