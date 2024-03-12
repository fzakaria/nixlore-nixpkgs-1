From: "khaled" <khaled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s: fails to start at aarch64-linux
Date: Tue, 12 Mar 2024 16:56:12 +0000
Message-ID: <295363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295363
X-GitHub-Login: khaled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to bring up k3s on aarch64-linux, pods get stuck in the following state:
```
kube-system   coredns-77ccd57875-j6kws                 0/1     Running            0               11m
kube-system   metrics-server-648b5df564-w7wgq          0/1     CrashLoopBackOff   6 (2m17s ago)   11m
kube-system   local-path-provisioner-957fdf8bc-rvt45   0/1     CrashLoopBackOff   6 (2m14s ago)   11m
kube-system   helm-install-traefik-5cjg6               1/1     Running            3 (88s ago)     11m
kube-system   helm-install-traefik-crd-2qffc           1/1     Running            3 (86s ago)     11m
```
The k3s logs reflect repeated errors related to nf_tables:
```
Mar 12 16:43:52 nixos k3s[920]: E0312 16:43:52.101522     920 proxier.go:1590] "Failed to execute iptables-restore" err=<
Mar 12 16:43:52 nixos k3s[920]:         exit status 2: iptables-restore v1.8.10 (nf_tables): Couldn't load match `mark':No such file or directory
Mar 12 16:43:52 nixos k3s[920]:
Mar 12 16:43:52 nixos k3s[920]:         Error occurred at line: 14
Mar 12 16:43:52 nixos k3s[920]:         Try `iptables-restore -h' or 'iptables-restore --help' for more information.
Mar 12 16:43:52 nixos k3s[920]:  >
```
No issues running the same thing on x86_64-linux.

I suspect there's some additional kernel config required on aarch64-linux, but it isn't obvious to me at the moment what this might be.

### Steps To Reproduce
Run the default package in the following flake on an aarch64-darwin or aarch64-linux machine: https://github.com/khaled/k3s-aarch64.

This will bring up an aarch64-linux virtual machine with k3s.

For aarch64-darwin, note that you'll need to have a linux builder set up; see: https://nixos.org/manual/nixpkgs/unstable/#sec-darwin-builder.

Also FWIW, note that I've only actually run the aarch64-darwin and x86_64-linux packages :)

### Expected behavior

K3s + all default services to come up correctly.

### Notify maintainers
@euank @mic92 @yajo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.6.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/xcadl56qxa44l2z40aabfsi1adlgn62y-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295363
