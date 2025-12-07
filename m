From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sun, 07 Dec 2025 15:32:35 +0000
Message-ID: <423945.rc2596387769@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2596387769
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/update.nix b/pkgs/by-name/re/regina-normal/update.nix
> @@ -0,0 +1,56 @@
> [...]
> +  fi
> +
> +  manifest_url=https://github.com/regina-normal/regina/releases/download/regina-$version/SHA256SUMS-signed.txt
> +
> +  HOME=$(mktemp -d)
> +  export GNUPGHOME=$(mktemp -d)
> +
> +  curl --silent --show-error --fail -o "$HOME/manifest.txt" "$manifest_url"

```suggestion
  curl --silent --show-error -o "$HOME/manifest.txt" -L "$manifest_url"
```
I had problems with the bare manifest URL returning a 302.
