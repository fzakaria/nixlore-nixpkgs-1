From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-rook-ceph: init at 0.9.3
Date: Tue, 15 Apr 2025 19:00:05 +0000
Message-ID: <398797.rc2045272664@nixpkgs.nixlore.dev>
In-Reply-To: <398797.patch.b7e9eb8362d8@nixpkgs.nixlore.dev>
References: <398797@nixpkgs.nixlore.dev> <398797.patch.b7e9eb8362d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398797#discussion_r2045272664
X-GitHub-Login: 0xda157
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

it provides shell completions, so they should be added:
```suggestion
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
        --bash <(${emulator} $out/bin/kubectl-rook-ceph --bash-completion) \
        --fish <(${emulator} $out/bin/kubectl-rook-ceph --fish-completion) \
        --zsh <(${emulator} $out/bin/kubectl-rook-ceph --zsh-completion)
      ''
    );
```
