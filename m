From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-cli: 4.7.0.2747 -> 6.2.1.4610
Date: Thu, 22 Aug 2024 18:20:05 +0000
Message-ID: <329764.rc1727616203@nixpkgs.nixlore.dev>
In-Reply-To: <329764.rc1726943825@nixpkgs.nixlore.dev>
References: <329764@nixpkgs.nixlore.dev> <329764.rc1726943825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329764#discussion_r1727616203
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonar-scanner-cli/package.nix b/pkgs/by-name/so/sonar-scanner-cli/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Scanner CLI for SonarQube and SonarCloud";
> +    homepage = "https://github.com/SonarSource/sonar-scanner-cli";
> +    license = lib.licenses.lgpl3Only;
> +    mainProgram = "sonar-scanner";
> +    platforms = lib.platforms.all;

It looks like this will list only Linux platforms on the NixOS website's nixpkgs/nixos-unstable browser.

All examples: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+jre.meta+platforms&type=code

OpenJump platforms def: https://github.com/NixOS/nixpkgs/blob/3a3585194796fd431880776dbe313252d1070378/pkgs/by-name/op/openjump/package.nix#L63

OpenJump on browser: https://search.nixos.org/packages?channel=unstable&show=openjump

I don't know if this is some metadata bug with things that depend on `jre`/`jdk` where `jdk` only lists Linux as supported.

`jdk` on browser: https://search.nixos.org/packages?channel=unstable&show=jdk

`jdk` platforms def (has more than what's shown on the website? Maybe `jre` isn't inheriting this?): https://github.com/NixOS/nixpkgs/blob/6253ab74614478bdf3b7899228cde7a3a62d9bc2/pkgs/development/compilers/openjdk/meta.nix#L6

`jre` def (child of `jdk`): https://github.com/NixOS/nixpkgs/blob/6253ab74614478bdf3b7899228cde7a3a62d9bc2/pkgs/development/compilers/openjdk/jre.nix#L9

You can definitely declare `jdk` in a dev shell for Darwin systems. It just uses `zulu` instead which does have Darwin builds.

https://search.nixos.org/packages?channel=unstable&show=zulu
