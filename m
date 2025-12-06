From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sat, 06 Dec 2025 22:46:13 +0000
Message-ID: <423945.rc2595638409@nixpkgs.nixlore.dev>
In-Reply-To: <423945.rc2595571690@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.rc2595571690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2595638409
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

You mean go back to checking manually? That seems much worse, almost as bad as not checking at all. But I could add an update script.
