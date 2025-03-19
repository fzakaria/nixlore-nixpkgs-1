From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_{8,9,10}: add updateScript; pnpm_10: 10.6.3 -> 10.6.5
Date: Wed, 19 Mar 2025 20:02:39 +0000
Message-ID: <390687.rc2004194144@nixpkgs.nixlore.dev>
In-Reply-To: <390687.rc2003212191@nixpkgs.nixlore.dev>
References: <390687@nixpkgs.nixlore.dev> <390687.rc2003212191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390687#discussion_r2004194144
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
> @@ -75,6 +79,27 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +        if [ "$latestTag" = "null" ]; then
> +          echo "No releases starting with v${majorVersion}"
> +          exit 0
> +        fi
> +
> +        latestVersion="''${latestTag#v}"
> +
> +        update-source-version ${finalAttrs.pname} "$latestVersion" --file=./pkgs/development/tools/pnpm/default.nix

The path is strictly required. `meta.location` points to `generic.nix`, which does not contain the actual version number nor the hash.

`update-source-version: error: Couldn't locate old source hash 'sha256-vB7+ku5NQLGnpkTlyp4YVcXF6vxrFRL5AXsxuSRUGds=' (or it appeared more than once) in '/home/scrumplex/Projects/nixpkgs/pkgs/development/tools/pnpm/generic.nix'!`
