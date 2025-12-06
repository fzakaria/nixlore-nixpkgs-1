From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sat, 06 Dec 2025 21:50:32 +0000
Message-ID: <423945.rc2595571690@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2595571690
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

```suggestion
  # Signed source tarball
  src = fetchurl {
    url = "https://github.com/regina-normal/regina/releases/download/regina-${finalAttrs.version}/regina-${finalAttrs.version}.tar.gz";
    hash = "sha256-dBMQFAmbdwg90dCQBP1ryXJCHHktGIzfQ/D9Ecpssu0=";
  };
```

We can use the hash value from https://github.com/regina-normal/regina/releases/download/regina-7.4.1/SHA256SUMS-signed.txt ~directly~* (after verifying the PGP signature on our end).

*: after passing it through `nix-hash --type sha256 --to-base64`
