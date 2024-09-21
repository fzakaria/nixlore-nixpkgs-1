From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Sat, 21 Sep 2024 00:48:21 +0000
Message-ID: <343184.rc1769375624@nixpkgs.nixlore.dev>
In-Reply-To: <343184.rc1768130980@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev> <343184.rc1768130980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1769375624
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    repo = pname;
> +    rev = "66655f6285fe8aad8f2d72646e9ed47c06245525";
> +    hash = "sha256-DwqqZBzLevuRCW6QzGyWdE+JtpW6b3EMDuiWtajv/U4=";
> +  };
> +
> +in
> +rustPlatform.buildRustPackage {
> +  inherit pname version src;

> Is this because we don't want too much stuff to be pre-processed before starting a build?

It's the same putting outside of build function and inside. Nix evaluates them in the same way, computes the derivation (`.drv`) and starts the build.

This is corrected because `repo = pname` pattern isn't useful and it is unnecessary to put several attributes into let-in to create condition for it.
