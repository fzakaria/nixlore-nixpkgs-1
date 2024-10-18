From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: add wasm extension
Date: Fri, 18 Oct 2024 23:44:28 +0000
Message-ID: <349645.rc1807108634@nixpkgs.nixlore.dev>
In-Reply-To: <349645.rc1807073318@nixpkgs.nixlore.dev>
References: <349645@nixpkgs.nixlore.dev> <349645.rc1807073318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349645#discussion_r1807108634
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/wasm/default.nix b/pkgs/tools/security/ghidra/extensions/wasm/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-aoSMNzv+TgydiXM4CbvAyu/YsxmdZPvpkZkYEE3C+V4=";
> +  };
> +
> +  # compile sleigh
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    pushd data

We're changing directory only for the configure phase (sleigh compilation). sourceRoot is still correct from unpack phase.
