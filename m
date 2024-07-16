From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.tailscale
Date: Tue, 16 Jul 2024 01:32:50 +0000
Message-ID: <327515.c2229814199@nixpkgs.nixlore.dev>
In-Reply-To: <327515@nixpkgs.nixlore.dev>
References: <327515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327515#issuecomment-2229814199
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current (4c10b45022a90a37da40c709e9551aed15788cf3) tailscale builds fine for me on `x86_64-linux`, but I gave it a try to be more "correct" anyway.

I attempted to change `postInstall` to the following as a fix:
```nix

  postInstall = ''
    ln -s $out/bin/tailscaled $out/bin/tailscale
  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
    wrapProgram $out/bin/tailscaled \
      --prefix PATH : ${lib.makeBinPath [ iproute2 iptables getent shadow ]} \
      --suffix PATH : ${lib.makeBinPath [ procps ]}

    local INSTALL="$out/bin/tailscale"

    sed -i -e "s#/usr/sbin#$out/bin#" -e "/^EnvironmentFile/d" ./cmd/tailscaled/tailscaled.service
    install -D -m0444 -t $out/lib/systemd/system ./cmd/tailscaled/tailscaled.service
  '' + lib.optionalString (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.emulatorAvailable buildPackages) ''
    installShellCompletion --cmd tailscale \
      --bash <(${stdenv.hostPlatform.emulator buildPackages} $out/bin/tailscale completion bash) \
      --fish <(${stdenv.hostPlatform.emulator buildPackages} $out/bin/tailscale completion fish) \
      --zsh <(${stdenv.hostPlatform.emulator buildPackages} $out/bin/tailscale completion zsh)
  '';
```
However I seem to get the following error:
```
evaling implicit 'postInstall' string hook
installShellCompletion: error: installed shell completion file `/nix/store/np9vqbjfl9jk7fl22vax9hbh4rs7r70m-tailscale-aarch64-unknown-linux-gnu-1.68.2/share/bash-completion/completions/tailscale.bash' does not exist or has zero size
/nix/store/wnbrksan5znxv61w053kvq0n980yvhs2-stdenv-linux/setup: line 193: pop_var_context: head of shell_variables not a function context
```
I also tried running `${stdenv.hostPlatform.emulator buildPackages} $out/bin/tailscale completion bash` itself in the `postInstall` just to see what happens, and got an exec format error, presumably that's the cause of not having a completion in the first place.
