From: "shirok1" <shirok1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: k9s 0.29.1 on aarch64-darwin
Date: Tue, 19 Dec 2023 09:10:37 +0000
Message-ID: <275336.c1862382137@nixpkgs.nixlore.dev>
In-Reply-To: <275336@nixpkgs.nixlore.dev>
References: <275336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275336#issuecomment-1862382137
X-GitHub-Login: shirok1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@katexochen @bryanasdev000 I succeeded after both adding proxyVendor and updating vendorHash

```console
bash-5.2$ nix build .#k9s
error: builder for '/nix/store/f8cmss60dlpzvx9dls32cfd2vwk8rwbj-k9s-0.29.1-go-modules.drv' failed with exit code 1;
       last 10 log lines:
       > go: downloading github.com/gorilla/mux v1.8.0
       > go: downloading gopkg.in/warnings.v0 v0.1.2
       > go: downloading go.starlark.net v0.0.0-20230525235612-a134d8f9ddca
       > go: downloading github.com/vbatts/tar-split v0.11.3
       > go: downloading github.com/go-logr/stdr v1.2.2
       > go: downloading github.com/docker/go-metrics v0.0.1
       > go: downloading github.com/containerd/cgroups v1.1.0
       > buildPhase completed in 2 minutes 26 seconds
       > Running phase: installPhase
       > cp: cannot create directory '/nix/store/4ajhyf10xk4n20fxdxkyxpji4y8gh7b8-k9s-0.29.1-go-modules/github.com/microsoft': File exists
       For full logs, run 'nix log /nix/store/f8cmss60dlpzvx9dls32cfd2vwk8rwbj-k9s-0.29.1-go-modules.drv'.
error: 1 dependencies of derivation '/nix/store/lkc8rdckniqw7pxcwqnsw96i1jinbcab-k9s-0.29.1.drv' failed to build
bash-5.2$ fd k9s
pkgs/applications/networking/cluster/k9s/
bash-5.2$ # add proxyVendor = true;
bash-5.2$ nix build .#k9s
error: hash mismatch in fixed-output derivation '/nix/store/8jxc225y590wjgnyawbgx2scbcc2v81l-k9s-0.29.1-go-modules.drv':
         specified: sha256-Wn/9vIyw99BudhhTnoN81Np70VInV6uo7Sru64nhPgk=
            got:    sha256-9w44gpaB2C/F7hTImjdeabWVgTU5AA/7OSJmAqayrzU=
error: 1 dependencies of derivation '/nix/store/536hq3d3j9shxn5arb5n2kb3w6203m6h-k9s-0.29.1.drv' failed to build
bash-5.2$ # change vendorHash = "sha256-9w44gpaB2C/F7hTImjdeabWVgTU5AA/7OSJmAqayrzU=";
bash-5.2$ nix build .#k9s
bash-5.2$
```

So this is a package maintenance bug rather than a platform bug?
