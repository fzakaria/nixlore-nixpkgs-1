From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: fix shell completions when cross compiling
Date: Thu, 30 Nov 2023 13:03:00 +0000
Message-ID: <271072.rc1410643927@nixpkgs.nixlore.dev>
In-Reply-To: <271072.rc1410595935@nixpkgs.nixlore.dev>
References: <271072@nixpkgs.nixlore.dev> <271072.rc1410595935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271072#discussion_r1410643927
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
> @@ -31,23 +34,23 @@ rustPlatform.buildRustPackage rec {
>    buildFeatures = lib.optional withPCRE2 "pcre2";
>  
>    preFixup = lib.optionalString enableManpages ''
> -    ${stdenv.hostPlatform.emulator buildPackages} $out/bin/rg --generate man > rg.1
> +    ${rg} --generate man > rg.1
>      installManPage rg.1
> -  '' + ''
> +  '' + lib.optionalString enableShellCompletions ''

i've asked about this idiom about 6 months ago, and there was a definite, but slim, preference toward exposing these types of options. that providing options for the edge-case behaviors is genuinely useful -- on rare occasion / to a small set of users, and it's cheap to do it.
