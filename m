From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sat, 06 Dec 2025 23:00:01 +0000
Message-ID: <423945.rc2595644875@nixpkgs.nixlore.dev>
In-Reply-To: <423945.rc2595571690@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.rc2595571690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2595644875
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +        ln -s "$downloadedFile" regina-${version}.tar.gz
> +        gpg --import ${publicKey}
> +        gpg --trust-model always --verify SHA256SUMS-signed.txt
> +        sha256sum -c --ignore-missing SHA256SUMS-signed.txt
> +        popd || exit 1
> +        mv "$downloadedFile" "$out"
> +      '';
> +    };

An update script is the place where checking the signature on the source tarball would belong, yes.

If the hash passed to `fetchurl` matches the one from upstream and the signature on that has been checked (either manually or in an update script), it is not adding any value to verify the PGP signature again during the build process.
