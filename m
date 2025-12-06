From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sat, 06 Dec 2025 22:06:11 +0000
Message-ID: <423945.rc2595583753@nixpkgs.nixlore.dev>
In-Reply-To: <423945.rc2595571690@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.rc2595571690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2595583753
X-GitHub-Login: noiioiu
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

> We can use the hash value from https://github.com/regina-normal/regina/releases/download/regina-7.4.1/SHA256SUMS-signed.txt directly (after verifying the PGP signature on our end).

This does not work because the hashes are different:
```
error: hash mismatch in fixed-output derivation '/nix/store/pdqy9p187asygmqmd9hwgsjspnbx20hi-source.drv':
         specified: sha256-dBMQFAmbdwg90dCQBP1ryXJCHHktGIzfQ/D9Ecpssu0=
            got:    sha256-E5R9SZsBxatV0fLv8rE9ANC8xZz7NAbect+SwKjo5N8=
error: 1 dependencies of derivation '/nix/store/nk2nikbfqh6p26s62raghj13ghqcxr7j-regina-normal-7.4.1.drv' failed to build
```
Some files are not included in the source tarball.
