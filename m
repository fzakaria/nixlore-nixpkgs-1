From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Tue, 02 Dec 2025 16:48:01 +0000
Message-ID: <423945.rc2582030478@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2582030478
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +  manifest = fetchurl {
> +    url = "https://github.com/regina-normal/regina/releases/download/regina-${finalAttrs.version}/SHA256SUMS-signed.txt";
> +    hash = "sha256-uXbyHnmkosMg2/9ikNaN7vKA2IZSxSGg2TdimD/YsXU=";
> +  };
> +
> +  # Benjamin Burton's PGP key
> +  publicKey = ./publickey.asc;

```suggestion
  src =
    let
      inherit (finalAttrs) version;
      manifest = fetchurl {
        url = "https://github.com/regina-normal/regina/releases/download/regina-${version}/SHA256SUMS-signed.txt";
        hash = "sha256-uXbyHnmkosMg2/9ikNaN7vKA2IZSxSGg2TdimD/YsXU=";
      };
      publicKey = ./publickey.asc; # Benjamin Burton's PGP key (https://people.debian.org/~bab/regina-key.txt)
    in
    fetchurl {
      url = "https://github.com/regina-normal/regina/releases/download/regina-${version}/regina-${version}.tar.gz";
      hash = "sha256-dBMQFAmbdwg90dCQBP1ryXJCHHktGIzfQ/D9Ecpssu0=";
      nativeBuildInputs = [ gnupg ];
      downloadToTemp = true;
      postFetch = ''
        pushd "$(mktemp -d)" || exit 1
        export GNUPGHOME=$PWD/gnupg
        mkdir -m 700 "$GNUPGHOME"
        ln -s ${manifest} SHA256SUMS-signed.txt
        ln -s "$downloadedFile" regina-${version}.tar.gz
        gpg --import ${publicKey}
        gpg --trust-model always --verify SHA256SUMS-signed.txt
        sha256sum -c --ignore-missing SHA256SUMS-signed.txt
        popd || exit 1
        mv "$downloadedFile" "$out"
      '';
    };
```

I'm happy with either this approach (verifying the source tarball using Benjamin Burton's public PGP key) or with using `fetchFromGitHub`. I would suggest the following changes though.

- Include a link to where the public key can be found, to make maintaining easier.
- `manifest` and `publicKey` don't get used outside of `fetchurl` so maybe limit their scope.
- `shellcheck` had a few suggestions about `postFetch`.
