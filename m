From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sat, 06 Dec 2025 22:21:01 +0000
Message-ID: <423945.rc2595613371@nixpkgs.nixlore.dev>
In-Reply-To: <423945.rc2595571690@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.rc2595571690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2595613371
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

That's right; I should have tested it properly before posting my review. I think this means we can remove the signature verification and go back to how it was before, with a single `fetchurl`.
