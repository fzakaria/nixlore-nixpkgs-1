From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sun, 07 Dec 2025 06:03:13 +0000
Message-ID: <423945.rc2595996794@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2595996794
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/update.nix b/pkgs/by-name/re/regina-normal/update.nix
> @@ -0,0 +1,60 @@
> [...]
> +  trap 'rm -rf "$HOME" "$GNUPGHOME"' EXIT
> +
> +  curl --silent --show-error --fail -o "$HOME/manifest.txt" "$manifest_url"
> +  gpg --import ${publicKey}
> +  gpg --trust-model always --verify "$HOME/manifest.txt"
> +  hash=$(gpg --decrypt "$HOME/manifest" 2>/dev/null \
> +         | awk '$2=="regina-" ENVIRON["version"] ".tar.gz" {print $1}' \
> +         | xargs nix-hash --type sha256 --to-sri)

```suggestion
  curl --silent --show-error -L "$manifest_url" -o "$HOME/SHA256SUMS-signed.txt"
  curl --silent --show-error https://people.debian.org/~bab/regina-key.txt | gpg --import -
  gpg --trust-model always --verify "$HOME/SHA256SUMS-signed.txt"
  
  hash=$(gpg --decrypt "$HOME/SHA256SUMS-signed.txt" 2>/dev/null \
         | awk '$2=="regina-" ENVIRON["version"] ".tar.gz" {print $1}' \
         | xargs nix-hash --type sha256 --to-sri)
```
If [Firefox](https://github.com/NixOS/nixpkgs/blob/93508aa7d1dcbc7464935914b8b7804ba44d5a14/pkgs/applications/networking/browsers/firefox/update.nix) gets to `curl` the signing key in I guess Regina does too.
