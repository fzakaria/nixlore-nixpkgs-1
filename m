From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] curl: fix build failures due to needing to propagate frameworks
Date: Thu, 26 Oct 2023 16:28:51 +0000
Message-ID: <263598.rc1373441268@nixpkgs.nixlore.dev>
In-Reply-To: <263598.rc1373427698@nixpkgs.nixlore.dev>
References: <263598@nixpkgs.nixlore.dev> <263598.rc1373427698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263598#discussion_r1373441268
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -246,4 +246,106 @@ rec {
> [...]
> +          then pkgs.runCommand pkg.name env ''
> +            # Iterate over the outputs in the package being replaced to make sure the proxy is
> +            # a fully functional replacement. This is like `symlinkJoin` except for outputs and
> +            # the contents of `nix-support`, which will be customized for the requested SDK.
> +            while IFS=$'\t\n' read -r outputName pkgOutputPath; do
> +              mkdir -p "''${!outputName}"
> +
> +              for targetPath in "$pkgOutputPath"/*; do

No, it’s just symlinking everything at the top-level unless it’s `nix-support` (because it needs to patch `propagated-build-inputs`).
