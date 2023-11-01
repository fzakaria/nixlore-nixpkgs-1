From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] numbat: init at 1.6.3
Date: Wed, 01 Nov 2023 14:37:36 +0000
Message-ID: <264241.rc1378887321@nixpkgs.nixlore.dev>
In-Reply-To: <264241.rc1378839086@nixpkgs.nixlore.dev>
References: <264241@nixpkgs.nixlore.dev> <264241.rc1378839086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264241#discussion_r1378887321
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numbat/package.nix b/pkgs/by-name/nu/numbat/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "sharkdp";
> +    repo = "numbat";
> +    rev = "v${version}";
> +    hash = "sha256-r6uPe2NL+6r/fKjf0C/5DLdB5YP3SIo8g8EsDxKP/3g=";
> +  };
> +
> +  cargoHash = "sha256-MPqJjCfIwgK8QigWQYfWAYlg9RNMzF4x+0SprS0raKY=";
> +

Unfortunately I do not know where to find the document.
I just added it because the compiler reported that Security was missing.

Since apple_sdk.frameworks originally exists in the darwin environment, many packages implicitly depend on it, such as this package.
However, these are impure and need to be explicitly added to the input in nix.
The frameworks are listed in [this file](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-sdk/frameworks.nix), but it is too much to include them all, so only the necessary ones should be added.
