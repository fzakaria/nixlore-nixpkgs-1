From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sat, 03 Jan 2026 04:20:03 +0000
Message-ID: <423945.rc2658704762@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2658704762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/update.nix b/pkgs/by-name/re/regina-normal/update.nix
> @@ -0,0 +1,55 @@
> [...]
> +  gpg --keyserver hkps://keyring.debian.org:443 --recv-keys 0x70A6BEDF542D38D9 2>/dev/null # Public key for Benjamin Burton <bab@debian.org>
> +  gpg --trust-model always --verify "$HOME/manifest.txt"
> +
> +  hash=$(gpg --decrypt "$HOME/manifest.txt" 2>/dev/null \
> +         | awk '$2=="regina-" ENVIRON["version"] ".tar.gz" {print $1}' \
> +         | xargs nix-hash --type sha256 --to-sri)
> +
> +  update-source-version ${attrPath} "$version" "$hash"

```suggestion
  update-source-version regina-normal "$version" "$hash"
```
