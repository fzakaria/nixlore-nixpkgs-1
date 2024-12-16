From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: verify that we've installed the correct versions of OnlyOffice
Date: Mon, 16 Dec 2024 08:55:36 +0000
Message-ID: <365514.rc1886422311@nixpkgs.nixlore.dev>
In-Reply-To: <365514.rc1886342515@nixpkgs.nixlore.dev>
References: <365514@nixpkgs.nixlore.dev> <365514.rc1886342515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365514#discussion_r1886422311
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -121,7 +130,11 @@ buildNpmPackage {
>      mkdir -p "$out_cryptpad/www/common/onlyoffice/dist"
>      ${lib.concatMapStringsSep "\n" onlyoffice_install onlyoffice_versions}
>      ${x2t_install}
> -    rdfind -makehardlinks true -makeresultsfile false "$out_cryptpad/www/common/onlyoffice/dist"
> +    # Run upstream's `install-onlyoffice.sh` script in `--check-only` mode to
> +    # verify that we've installed the correct versions of the various
> +    # OnlyOffice components.
> +    patchShebangs --build $out_cryptpad/install-onlyoffice.sh

I don't think I can? IIUC, I'm patching a file that's created by the `npm run install:components` command we ran earlier in the `postInstall` that we're inside of.
