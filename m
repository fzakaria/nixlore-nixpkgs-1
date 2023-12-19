From: "shirok1" <shirok1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: k9s 0.29.1 on aarch64-darwin
Date: Tue, 19 Dec 2023 07:05:16 +0000
Message-ID: <275336.c1862228716@nixpkgs.nixlore.dev>
In-Reply-To: <275336@nixpkgs.nixlore.dev>
References: <275336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275336#issuecomment-1862228716
X-GitHub-Login: shirok1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bryanasdev000 Hi, but sorry I'm new in Nix and the easier way I can think of is to add this to my configuration:

```nix
        nixpkgs.overlays = [
          (final: prev: {
            k9s = prev.k9s.overrideAttrs (old: {
              proxyVendor = true;
            });
          })
        ];
```

What I get is basically the same:

```console
$ darwin-rebuild switch --flake ~/.config/nix-darwin --show-trace
building the system configuration...
error: builder for '/nix/store/f8cmss60dlpzvx9dls32cfd2vwk8rwbj-k9s-0.29.1-go-modules.drv' failed with exit code 1;
       last 10 log lines:
       > go: downloading github.com/gorilla/mux v1.8.0
       > go: downloading go.starlark.net v0.0.0-20230525235612-a134d8f9ddca
       > go: downloading gopkg.in/warnings.v0 v0.1.2
       > go: downloading github.com/vbatts/tar-split v0.11.3
       > go: downloading github.com/go-logr/stdr v1.2.2
       > go: downloading github.com/docker/go-metrics v0.0.1
       > go: downloading github.com/containerd/cgroups v1.1.0
       > buildPhase completed in 1 minutes 7 seconds
       > Running phase: installPhase
       > cp: cannot create directory '/nix/store/4ajhyf10xk4n20fxdxkyxpji4y8gh7b8-k9s-0.29.1-go-modules/github.com/microsoft': File exists
       For full logs, run 'nix log /nix/store/f8cmss60dlpzvx9dls32cfd2vwk8rwbj-k9s-0.29.1-go-modules.drv'.
error: 1 dependencies of derivation '/nix/store/kv1wxp5swn0fwaf4n3g0024frnl3dfx2-k9s-0.29.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n7x292x0rrzn0r1j6l5vp261b8j8sx9f-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w74r0i8h318nbam4njhbsxw0gxfjla89-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j8ky94ysgcag6idw0fai0qc872mbs7dd-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mninhnn43sbn5zh9zl0dkxazvd22r9xn-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dvri46m7rg8clq4ccfp2k6bn319g07mg-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/djc8ms3m3a8db2n0jxadgq7agg5vcd2z-activation-shiroki.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pvqwc7j63ilyag08x0akiis0hbwqgkn0-darwin-system-24.05.20231218.886c9ae+darwin4.4b9b83d.drv' failed to build
```

Should I try forking nixpkgs, modify it and point my flake input to my fork?
