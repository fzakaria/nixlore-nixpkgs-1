From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proton-vpn-local-agent: hardcodded to the default python interpretor
Date: Wed, 23 Apr 2025 10:02:13 +0000
Message-ID: <401088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401088
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Proton VPN Local Agent installs a rust library as a python one using the default python version:
https://github.com/NixOS/nixpkgs/blob/fe652dea626d8344668d370c15b83e6902dddc70/pkgs/by-name/pr/proton-vpn-local-agent/package.nix#L27

The problem is that any application that depends on that library, will use the stable python version and not the version you are asking in the build. So if you are doing a nix build .#python313Packages.proton-vpn-network-manager, it won't work since you are building the 3.13 python package, while it's dependency was built for python 3.12 (the default python3) version (as it's mentioned in the package recipe).

### Steps to reproduce

Use any Python version other than the default one to build an application that depends on `proton-vpn-local-agent`:
`nix build .#python313Packages.proton-vpn-network-manager`

### Expected behaviour

All apps that depend on this library should build as expected no matter what Python version is specified.

### Screenshots

_No response_

### Relevant log output

```console
# ModuleNotFoundError: No module named 'proton.vpn.local_agent'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`                                                                                                                                                                                                                   
 - host os: `Linux 6.14.2, NixOS, 25.05 (Warbler), 25.05.20250417.b024ced`                                                                                                                                                                    
 - multi-user?: `yes`                                                                                                                                                                                                                         
 - sandbox: `yes`                                                                                                                                                                                                                             
 - version: `nix-env (Nix) 2.28.1`                                                                                                                                                                                                            
 - channels(root): `"nixos"`                                                                                                                                                                                                                  
 - nixpkgs: `/nix/store/isfbldda5j8j6x3nbv1zim0c0dpf90v8-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/401088
