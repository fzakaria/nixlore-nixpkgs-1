From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lima: 1.0.7 -> 1.1.1 with extracting lima-additional-guestagents
Date: Tue, 10 Jun 2025 05:18:38 +0000
Message-ID: <415093.rc2136931488@nixpkgs.nixlore.dev>
In-Reply-To: <415093.rc2134987771@nixpkgs.nixlore.dev>
References: <415093@nixpkgs.nixlore.dev> <415093.rc2134987771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415093#discussion_r2136931488
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lima/package.nix b/pkgs/by-name/li/lima/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +  # It attaches entitlements with codesign and strip removes those,
> +  # voiding the entitlements and making it non-operational.
> +  dontStrip = stdenv.hostPlatform.isDarwin;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make "VERSION=v${finalAttrs.version}" "CC=${stdenv.cc.targetPrefix}cc" native

How about this change? https://github.com/NixOS/nixpkgs/pull/415093/commits/241c97366d461fc228b9553d1c4132b8aa13007b
