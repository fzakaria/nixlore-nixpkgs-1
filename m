From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] extism-cli: 0.1.0 -> 0.3.8
Date: Sun, 31 Dec 2023 11:46:08 +0000
Message-ID: <277606.rc1438870358@nixpkgs.nixlore.dev>
In-Reply-To: <277606.patch.c387a33b18f9@nixpkgs.nixlore.dev>
References: <277606@nixpkgs.nixlore.dev> <277606.patch.c387a33b18f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277606#discussion_r1438870358
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/extism-cli/default.nix b/pkgs/development/tools/extism-cli/default.nix
> @@ -1,37 +1,29 @@
> [...]
> -    # Pass a reasonable writable directory which can still be overwritten with another --prefix argument.
> -    wrapProgram "$out/bin/extism" \
> -      --add-flags '--prefix $HOME/.local'
> +  vendorHash = "sha256-sSKiwYT5EP0FQJbhgv9ZFDwwwvIJ66yMULbj529AZwY=";
>  
> -    runHook postInstall
> -  '';
> +  doCheck = false; # Tests require network access

```suggestion
  doCheck = false; # Tests require network access

  postInstall = ''
    local INSTALL="$out/bin/extism"
    installShellCompletion --cmd extism \
      --bash <($out/bin/containerlab completion bash) \
      --fish <($out/bin/containerlab completion fish) \
      --zsh <($out/bin/containerlab completion zsh)
  '';
```
You will also need
```
  nativeBuildInputs = [ installShellFiles ];
```
but this adds shell completions.
