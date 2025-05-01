From: "SmolPatches" <SmolPatches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: Sui mainnet 1.46.3 to close #303467
Date: Thu, 01 May 2025 19:16:40 +0000
Message-ID: <400417.rc2070685982@nixpkgs.nixlore.dev>
In-Reply-To: <400417.rc2065032357@nixpkgs.nixlore.dev>
References: <400417@nixpkgs.nixlore.dev> <400417.rc2065032357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400417#discussion_r2070685982
X-GitHub-Login: SmolPatches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sui/package.nix b/pkgs/by-name/su/sui/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      pname = "sui-patched";
> +      description = "patched Sui binaries for nix compat";
> +      version = "${type}-v${version_number}";
> +      src = fetchurl {
> +        url = "https://github.com/MystenLabs/sui/releases/download/${finalAttrs.version}/sui-${finalAttrs.version}-ubuntu-${arch}.tgz";
> +        hash = vhash;
> +      };
> +      sourceRoot = ".";

Resolving this because I moved to fetchzip which doesnt have this issue.
