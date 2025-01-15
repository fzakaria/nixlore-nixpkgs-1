From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morph: install shell completions
Date: Wed, 15 Jan 2025 14:43:06 +0000
Message-ID: <374034.rc1916778710@nixpkgs.nixlore.dev>
In-Reply-To: <374034.patch.59a03e19445c@nixpkgs.nixlore.dev>
References: <374034@nixpkgs.nixlore.dev> <374034.patch.59a03e19445c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374034#discussion_r1916778710
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morph/package.nix b/pkgs/by-name/mo/morph/package.nix
> @@ -30,6 +31,9 @@ buildGoModule rec {
>      mkdir -p $lib
>      cp -v ./data/*.nix $lib
>      wrapProgram $out/bin/morph --prefix PATH : ${lib.makeBinPath [ openssh ]};
> +    installShellCompletion --cmd morph \
> +      --bash <($out/bin/morph --completion-script-bash) \
> +      --zsh <($out/bin/morph --completion-script-zsh)

This needs to be conditional, see #308283
