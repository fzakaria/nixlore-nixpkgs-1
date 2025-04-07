From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.{nix_2_28,nix_2_26}: switch simplified meson build
Date: Mon, 07 Apr 2025 23:39:02 +0000
Message-ID: <393509.rc2032150081@nixpkgs.nixlore.dev>
In-Reply-To: <393509.patch.abd52dd8723a@nixpkgs.nixlore.dev>
References: <393509@nixpkgs.nixlore.dev> <393509.patch.abd52dd8723a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393509#discussion_r2032150081
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/nix-for-tests.nix b/lib/tests/nix-for-tests.nix
> @@ -12,10 +12,4 @@
> [...]
> -builtins.mapAttrs (
> -  attr: pkg:
> -  if lib.versionAtLeast pkg.version "2.26" then
> -    pkg.overrideScope (finalScope: prevScope: { aws-sdk-cpp = null; })
> -  else
> -    pkg.override { withAWS = false; }
> -) pkgs.nixVersions
> +builtins.mapAttrs (attr: pkg: pkg.override { withAWS = false; }) pkgs.nixVersions

Can we keep for https://github.com/NixOS/nixpkgs/pull/396945 ?
