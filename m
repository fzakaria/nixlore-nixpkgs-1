From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noti: Migrate and refactor
Date: Fri, 02 May 2025 14:45:34 +0000
Message-ID: <402696.rc2071722547@nixpkgs.nixlore.dev>
In-Reply-To: <402696.patch.d57be0558465@nixpkgs.nixlore.dev>
References: <402696@nixpkgs.nixlore.dev> <402696.patch.d57be0558465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402696#discussion_r2071722547
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noti/package.nix b/pkgs/by-name/no/noti/package.nix
> @@ -1,28 +1,34 @@
> [...]
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Cocoa;
> +  buildPhase = ''
> +    mkdir -p out
> +    go build -o out/noti ./cmd/noti
> +  '';

What's the point of using this and `buildGoModule` ???
