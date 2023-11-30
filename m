From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: fix cross compilation
Date: Thu, 30 Nov 2023 00:45:00 +0000
Message-ID: <270521.rc1410028160@nixpkgs.nixlore.dev>
In-Reply-To: <270521.rc1409762122@nixpkgs.nixlore.dev>
References: <270521@nixpkgs.nixlore.dev> <270521.rc1409762122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270521#discussion_r1410028160
X-GitHub-Login: uninsane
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

thanks for catching this. followup PR is here: https://github.com/NixOS/nixpkgs/pull/271072
