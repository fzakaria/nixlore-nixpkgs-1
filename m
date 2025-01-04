From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ast-grep: rename command sg to ast-grep
Date: Sat, 04 Jan 2025 07:14:15 +0000
Message-ID: <369666.rc1902655031@nixpkgs.nixlore.dev>
In-Reply-To: <369666.rc1902586108@nixpkgs.nixlore.dev>
References: <369666@nixpkgs.nixlore.dev> <369666.rc1902586108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369666#discussion_r1902655031
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ast-grep/package.nix b/pkgs/by-name/as/ast-grep/package.nix
> @@ -26,12 +28,22 @@ rustPlatform.buildRustPackage rec {
> [...]
> -      --bash <($out/bin/sg completions bash) \
> -      --fish <($out/bin/sg completions fish) \
> -      --zsh <($out/bin/sg completions zsh)
> -  '';
> +  cargoBuildFlags = [
> +    "--package ast-grep"
> +    "--bin ast-grep"
> +  ];

https://ast-grep.github.io/guide/quick-start.html

In ast-grep's doc, it also remove `sg` on Linux
