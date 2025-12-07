From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sun, 07 Dec 2025 05:30:25 +0000
Message-ID: <423945.rc2595968429@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2595968429
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/update.nix b/pkgs/by-name/re/regina-normal/update.nix
> @@ -0,0 +1,60 @@
> [...]
> +  curl --silent --show-error --fail -o "$HOME/manifest.txt" "$manifest_url"
> +  gpg --import ${publicKey}
> +  gpg --trust-model always --verify "$HOME/manifest.txt"
> +  hash=$(gpg --decrypt "$HOME/manifest" 2>/dev/null \
> +         | awk '$2=="regina-" ENVIRON["version"] ".tar.gz" {print $1}' \
> +         | xargs nix-hash --type sha256 --to-sri)
> +
> +  update-source-version "${pname}" "$version" "$hash" --ignore-same-version --source-key=src

```suggestion
  update-source-version ${attrPath} "$version" "$hash"
```
