From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/kubernetes: Add authz and authn kubeconfigs to control-plane
Date: Mon, 16 Sep 2024 21:25:54 +0000
Message-ID: <342403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342403
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Currently, no authz or authn kubeconfigs are supplied to `kube-controller-manager` and `kube-scheduler`. This means that these components won't be able to authenticate requests made from other components (users, serviceaccounts, etc.) to their API.

Practically, this means that things like `prometheus-operator` attempting to fetch those components' metrics via a
```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: whatever
rules:
  - nonResourceURLs:
      - "/metrics"
    verbs: ["get"]
```
RBAC role will fail with the component 403ing and telling you that `system:anonymous` isn't allowed to access this API.

I initially thought that hard-coding these parameters to the standard `kubeconfig` would be good enough but in my experience, there's nothing worse than stuff hard-coded in nixpkgs you need to hack around in your own config when you want to get something working from a different point of view than the module author's so I think it's nice to provide a sane default and let people override it if needed.

So, I extended `mkKubeconfigOptions` to allow you to set the defaults of the kubeconfig options you're creating to another kubeconfig's value. By default the plain kubeconfig you pass in will be used for authn and authz and you can override it to whatever you wish if you have a specific use-case I haven't thought of.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
cc: @NixOS/kubernetes
Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/342403
base-commit: d43d78b0b0fe6124c8ac77ee515cff54118cb0bf
