From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-licenses: fix returning empty output when GOROOT differs from built environment
Date: Thu, 11 Jan 2024 09:04:05 +0000
Message-ID: <279620.rc1448521848@nixpkgs.nixlore.dev>
In-Reply-To: <279620.patch.ea633d632d54@nixpkgs.nixlore.dev>
References: <279620@nixpkgs.nixlore.dev> <279620.patch.ea633d632d54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279620#discussion_r1448521848
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/go-licenses/default.nix b/pkgs/development/tools/misc/go-licenses/default.nix
> @@ -26,13 +27,21 @@ buildGoModule rec {
> [...]
>        --bash <("$out/bin/go-licenses" completion bash) \
>        --fish <("$out/bin/go-licenses" completion fish) \
>        --zsh  <("$out/bin/go-licenses" completion zsh)
> +
> +    # workaround empty output when GOROOT differs from built environment
> +    # see https://github.com/google/go-licenses/issues/149
> +    wrapProgram $out/bin/go-licenses \
> +      --run 'export GOROOT=$(dirname $(realpath $(which go)))/..'

Why depend on Go and which being in the PATH? Would it not be better to add them as a dependency?
