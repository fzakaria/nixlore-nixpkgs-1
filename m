From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installShellFiles: add support for additional shells in `installShellCompletion`
Date: Mon, 28 Sep 2026 10:45:06 +0000
Message-ID: <384084.c5868347439@nixpkgs.nixlore.dev>
In-Reply-To: <384084@nixpkgs.nixlore.dev>
References: <384084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384084#issuecomment-5868347439
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*(just sharing an idea)*

Currently a lot of packages include something along the lines of:
```nix
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd foo \
      --bash <($out/bin/foo completion bash) \
      --fish <($out/bin/foo completion fish) \
      --zsh  <($out/bin/foo completion zsh)
  '';
```
if the script changed to something like
```bash
installShellCompletion --cmd foo --per-shell-template "$out/bin/foo completion %"
```
`installShellCompletion` could try generating the completions for all shells (ignoring errors) and packages using `--per-shell-template` would not need to be updated as support for new shell completions is finalized.
