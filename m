From: "vinylen" <vinylen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-rook-ceph: init at 0.9.3
Date: Tue, 15 Apr 2025 20:01:11 +0000
Message-ID: <398797.rc2045383514@nixpkgs.nixlore.dev>
In-Reply-To: <398797.rc2045272664@nixpkgs.nixlore.dev>
References: <398797@nixpkgs.nixlore.dev> <398797.rc2045272664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398797#discussion_r2045383514
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-rook-ceph/package.nix b/pkgs/by-name/ku/kubectl-rook-ceph/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-stWuRej3ogGETLzVabMRfakoK358lJbK56/hjBh2k2M=";
> +  };
> +
> +  vendorHash = "sha256-fB3S946nv1uH9blek6w2EmmYYcdnBcEbmYELfPH9A04=";
> +
> +  postInstall = ''
> +    ln -s $out/bin/cmd $out/bin/kubectl-rook-ceph
> +  '';

Thank you for showing this, i had no idea :) I tried the following but found that kubectl-rook-ceph requires a valid kubeconfig for generating shell completions..

 ```
 nativeBuildInputs = [ installShellFiles ];
  postInstall =
    ''
      ln -s $out/bin/cmd $out/bin/kubectl-rook-ceph
    ''
    + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
      let
        emulator = stdenv.hostPlatform.emulator buildPackages;
      in
      ''
        installShellCompletion --cmd kubectl-rook-ceph \
        --bash <(${emulator} $out/bin/kubectl-rook-ceph completion bash) \
        --fish <(${emulator} $out/bin/kubectl-rook-ceph completion fish) \
        --zsh <(${emulator} $out/bin/kubectl-rook-ceph completion zsh)
      ''
    );
```
Build failure complaining about "invalid configuration":
```
> Running phase: installPhase
> Error: invalid configuration: no configuration has been provided, try setting KUBERNETES_MASTER environment variable
> Error: invalid configuration: no configuration has been provided, try setting KUBERNETES_MASTER environment variable
> Error: invalid configuration: no configuration has been provided, try setting KUBERNETES_MASTER environment variable
> ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/nrs3qr4sl2gwijg06i0b6ld67yxma98y-kubectl-rook-ceph-0.9.3/share/bash-completion/completions/kubectl-rook-ceph.bash' does not exist or has zero size
```
https://github.com/rook/kubectl-rook-ceph/issues/353

I'm not sure if it's possible to generate the completion commands in this case?
