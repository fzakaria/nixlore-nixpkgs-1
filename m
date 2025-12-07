From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sun, 07 Dec 2025 12:53:05 +0000
Message-ID: <423945.rc2596288725@nixpkgs.nixlore.dev>
In-Reply-To: <423945.rc2595991487@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.rc2595991487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2596288725
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/update.nix b/pkgs/by-name/re/regina-normal/update.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  manifest_url=$(echo $release \
> +                 | jq -r '.assets[] | select (.name == "SHA256SUMS-signed.txt") | .browser_download_url')
> +
> +  HOME="$(mktemp -d)"
> +  export GNUPGHOME="$(mktemp -d)"
> +  chmod 700 "$GNUPGHOME"
> +  trap 'rm -rf "$HOME" "$GNUPGHOME"' EXIT

Probably not. I copied another update script and edited it.
