From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: fix cross compilation
Date: Wed, 29 Nov 2023 19:18:36 +0000
Message-ID: <270521.rc1409762122@nixpkgs.nixlore.dev>
In-Reply-To: <270521.patch.2319f134fb64@nixpkgs.nixlore.dev>
References: <270521@nixpkgs.nixlore.dev> <270521.patch.2319f134fb64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270521#discussion_r1409762122
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
> @@ -28,10 +30,10 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    $out/bin/rg --generate man > rg.1
> +  preFixup = lib.optionalString enableManpages ''
> +    ${stdenv.hostPlatform.emulator buildPackages} $out/bin/rg --generate man > rg.1
>      installManPage rg.1
> -
> +  '' + ''
>      installShellCompletion --cmd rg \
>        --bash <($out/bin/rg --generate complete-bash) \

Shouldn't an emulator be used here as well?

Right now this still gives me `/nix/store/xsy68p2vfcgflar0myiaz1d3na3rahym-stdenv-linux/setup: line 116: /nix/store/w09632mxy4jy9fiv4yn93h0a1saijh8v-ripgrep-aarch64-unknown-linux-gnu-14.0.1/bin/rg: cannot execute binary file: Exec format error` while building. It only doesn't fail because it's in a substitution.
