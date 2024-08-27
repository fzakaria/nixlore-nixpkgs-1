From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-tree-sitter: init at 1.1.2
Date: Tue, 27 Aug 2024 00:46:49 +0000
Message-ID: <333951.rc1731981526@nixpkgs.nixlore.dev>
In-Reply-To: <333951.rc1728163710@nixpkgs.nixlore.dev>
References: <333951@nixpkgs.nixlore.dev> <333951.rc1728163710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333951#discussion_r1731981526
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kak-tree-sitter-unwrapped/package.nix b/pkgs/by-name/ka/kak-tree-sitter-unwrapped/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  fetchFromSourcehut,
> +  nix-update-script,
> +  testers,
> +  kak-tree-sitter-unwrapped,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "kak-tree-sitter-unwrapped";

> What about making this the default `kak-tree-sitter` while the wrapped version is called `kak-tree-sitter-wrapped`?

I would not like that, to be honest. My rationale here is that the package should have maximum functionality by default. You install it and you are done. 

If you really cannot afford the 16Mib necessary for `tcc` you can always get rid of it, but that does not justify imposing a worse out-of-the-box experience for other users.
