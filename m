From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sun, 07 Dec 2025 13:20:12 +0000
Message-ID: <423945.rc2596304551@nixpkgs.nixlore.dev>
In-Reply-To: <423945.rc2595996794@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.rc2595996794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2596304551
X-GitHub-Login: noiioiu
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

I used the following instead of `curl`:
```
  gpg --keyserver hkps://keyring.debian.org:443 --recv-keys 0x70A6BEDF542D38D9 2> /dev/null
```
