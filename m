From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: fix shell completions when cross compiling
Date: Thu, 30 Nov 2023 12:23:13 +0000
Message-ID: <271072.rc1410595935@nixpkgs.nixlore.dev>
In-Reply-To: <271072.patch.71b9377fab4f@nixpkgs.nixlore.dev>
References: <271072@nixpkgs.nixlore.dev> <271072.patch.71b9377fab4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271072#discussion_r1410595935
X-GitHub-Login: Ma27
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

Hmm, is there any particular reason we need these options anyways?
