From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Fri, 20 Sep 2024 07:34:16 +0000
Message-ID: <343184.rc1768128843@nixpkgs.nixlore.dev>
In-Reply-To: <343184.patch.af4720c14d86@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev> <343184.patch.af4720c14d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1768128843
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  };
> +
> +in
> +rustPlatform.buildRustPackage {
> +  inherit pname version src;
> +
> +  cargoLock = {
> +    lockFile = src + "/Cargo.lock";

This won't work. It's an Input From Derivation (IFD) because the content of Cargo.lock is parsed in Nix code and the crates are converted to individual derivations. If there are `git+` in Cargo.lock you have to also upload it.
