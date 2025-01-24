From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-bootc: init at 0.1.2
Date: Fri, 24 Jan 2025 19:47:26 +0000
Message-ID: <376469.rc1929161913@nixpkgs.nixlore.dev>
In-Reply-To: <376469.patch.361f29cf6948@nixpkgs.nixlore.dev>
References: <376469@nixpkgs.nixlore.dev> <376469.patch.361f29cf6948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376469#discussion_r1929161913
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-bootc/package.nix b/pkgs/by-name/po/podman-bootc/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  buildInputs = [
> +    libvirt
> +    libisoburn
> +  ];
> +
> +  # All tests depend on booting virtual machines, which is infeasible here.
> +  doCheck = false;
> +

We should also install the shell completion. The emulator stuff will make it work when cross compiling (and when possible) as well
```suggestion

  postInstall =
    let
      podman-bootc = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/podman-bootc";
    in
    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
      installShellCompletion --cmd podman-bootc \
        --bash <(${podman-bootc} completion bash) \
        --fish <(${podman-bootc} completion fish) \
        --zsh <(${podman-bootc} completion zsh)
    ''; 
```
