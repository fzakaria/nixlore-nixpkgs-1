From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: fix build for macOS
Date: Mon, 09 Dec 2024 01:32:57 +0000
Message-ID: <363327.rc1875147875@nixpkgs.nixlore.dev>
In-Reply-To: <363327.patch.900e2525d7b5@nixpkgs.nixlore.dev>
References: <363327@nixpkgs.nixlore.dev> <363327.patch.900e2525d7b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363327#discussion_r1875147875
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -52,13 +51,15 @@ stdenv.mkDerivation {
> [...]
> -      --bash <(xvfb-run $out/bin/${appname} --completion bash) \
> -      --fish <(xvfb-run $out/bin/${appname} --completion fish)
> -    installShellCompletion --cmd ${pname} \
> -      --bash <(xvfb-run $out/bin/${appname} --completion bash) \
> -      --fish <(xvfb-run $out/bin/${appname} --completion fish)
> +  postInstall = ""
> +    # Install shell completion on Linux (there is no xvfb-run on macOS)
> +    + lib.optionalString stdenv.isLinux ''

```suggestion
  # Install shell completion on Linux (there is no xvfb-run on macOS)
  postInstall = lib.optionalString stdenv.isLinux ''
```
