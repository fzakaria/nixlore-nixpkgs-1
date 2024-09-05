From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: devendor OpenSSL from Rust packages
Date: Thu, 05 Sep 2024 14:53:54 +0000
Message-ID: <339805.rc1745704004@nixpkgs.nixlore.dev>
In-Reply-To: <339805.patch.335bd898d6e6@nixpkgs.nixlore.dev>
References: <339805@nixpkgs.nixlore.dev> <339805.patch.335bd898d6e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339805#discussion_r1745704004
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltachat-rpc-server/package.nix b/pkgs/by-name/de/deltachat-rpc-server/package.nix
> @@ -10,10 +9,11 @@ rustPlatform.buildRustPackage {
> [...]
>  
>    nativeBuildInputs = [
> -    perl
>      pkg-config
>    ];
>  
> +  OPENSSL_NO_VENDOR = true;
> +

There’s no `openssl` here; is this really correct?
