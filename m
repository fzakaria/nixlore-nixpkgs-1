From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] @angular/cli: install shell completions
Date: Tue, 16 Jul 2024 16:10:07 +0000
Message-ID: <327583.rc1679697445@nixpkgs.nixlore.dev>
In-Reply-To: <327583.patch.3dfaa447a838@nixpkgs.nixlore.dev>
References: <327583@nixpkgs.nixlore.dev> <327583.patch.3dfaa447a838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327583#discussion_r1679697445
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -23,6 +23,13 @@ final: prev: {
>      prePatch = ''
>        export NG_CLI_ANALYTICS=false
>      '';
> +    nativeBuildInputs = [ pkgs.installShellFiles ];
> +    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    for shell in bash zsh; do

You can avoid the temporary file by using the different invocation for `installShellCompletion`:
```
      installShellCompletion --cmd ng \
        --bash <($out/bin/ng completion script) \
        --zsh <($out/bin/ng completion script)
```
I don't know anything about zsh, does it indeed use the same completions as bash?
