From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubecolor: add shell completion support
Date: Wed, 18 Sep 2024 20:10:42 +0000
Message-ID: <342805.c2359318263@nixpkgs.nixlore.dev>
In-Reply-To: <342805@nixpkgs.nixlore.dev>
References: <342805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342805#issuecomment-2359318263
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if you want to pursue this, but something like this seems to work - not sure the dependency on kubectl is acceptable though:
```
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd kubecolor \
      --bash <(${lib.getExe kubectl} completion bash) \
      --fish <(${lib.getExe kubectl} completion fish) \
      --zsh <(${lib.getExe kubectl} completion zsh)
    echo "complete -o default -F __start_kubectl kubecolor" >> $out/share/bash-completion/completions/kubecolor.bash
    # similar for fish/zsh?
  '';
```
