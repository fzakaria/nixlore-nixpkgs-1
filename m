From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebook: init at 0.2.9
Date: Tue, 15 Apr 2025 22:07:46 +0000
Message-ID: <398406.rc2045609482@nixpkgs.nixlore.dev>
In-Reply-To: <398406.rc2045297969@nixpkgs.nixlore.dev>
References: <398406@nixpkgs.nixlore.dev> <398406.rc2045297969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398406#discussion_r2045609482
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codebook/package.nix b/pkgs/by-name/co/codebook/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "blopker";
> +    repo = "codebook";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-DDh9yQn5KqsKTi0YP4ulxVMmZv74CgaLA7QF67TnfYY=";
> +  };
> +
> +  buildAndTestSubdir = "crates/codebook-lsp";

Because that's also what `harper` and `harper-ls` does. 

There are also technically other binaries within `codebook`, but I don't need them / am not sure how production ready they are whilst the LSP works for my needs.
