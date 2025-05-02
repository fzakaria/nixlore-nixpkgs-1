From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noti: Migrate and refactor
Date: Fri, 02 May 2025 15:13:58 +0000
Message-ID: <402696.rc2071761566@nixpkgs.nixlore.dev>
In-Reply-To: <402696.rc2071722906@nixpkgs.nixlore.dev>
References: <402696@nixpkgs.nixlore.dev> <402696.rc2071722906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402696#discussion_r2071761566
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noti/package.nix b/pkgs/by-name/no/noti/package.nix
> @@ -1,28 +1,34 @@
> [...]
> +  buildPhase = ''
> +    mkdir -p out
> +    go build -o out/noti ./cmd/noti
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -m755 out/noti $out/bin/

@drupol Removed and used subPackages = [ "cmd/noti" ]; instead.
