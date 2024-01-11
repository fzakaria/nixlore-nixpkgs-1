From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-licenses: fix returning empty output when GOROOT differs from built environment
Date: Thu, 11 Jan 2024 09:04:21 +0000
Message-ID: <279620.rc1448522129@nixpkgs.nixlore.dev>
In-Reply-To: <279620.patch.ea633d632d54@nixpkgs.nixlore.dev>
References: <279620@nixpkgs.nixlore.dev> <279620.patch.ea633d632d54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279620#discussion_r1448522129
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/go-licenses/default.nix b/pkgs/development/tools/misc/go-licenses/default.nix
> @@ -26,13 +27,21 @@ buildGoModule rec {
> [...]
>      installShellCompletion --cmd go-licenses \
>        --bash <("$out/bin/go-licenses" completion bash) \
>        --fish <("$out/bin/go-licenses" completion fish) \
>        --zsh  <("$out/bin/go-licenses" completion zsh)
> +
> +    # workaround empty output when GOROOT differs from built environment
> +    # see https://github.com/google/go-licenses/issues/149
> +    wrapProgram $out/bin/go-licenses \

```suggestion
    wrapProgram "$out/bin/go-licenses" \
```
