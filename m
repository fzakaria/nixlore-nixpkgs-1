From: "petertriho" <petertriho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: init at 1.0.8-1
Date: Fri, 01 Nov 2024 09:43:21 +0000
Message-ID: <330996.rc1825640156@nixpkgs.nixlore.dev>
In-Reply-To: <330996.rc1825626729@nixpkgs.nixlore.dev>
References: <330996@nixpkgs.nixlore.dev> <330996.rc1825626729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330996#discussion_r1825640156
X-GitHub-Login: petertriho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    mkdir -p $out/share/fish-lsp
> +    cp -r . $out/share/fish-lsp
> +
> +    makeWrapper ${lib.getExe nodejs} "$out/bin/fish-lsp" \
> +      --add-flags "$out/share/fish-lsp/out/cli.js"
> +
> +    installShellCompletion --cmd fish-lsp \
> +      --fish <($out/bin/fish-lsp complete --fish)

Fixed
