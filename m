From: "BSFishy" <BSFishy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/k3s: autoDeployCharts failes when specifying values as a path
Date: Tue, 15 Jul 2025 14:51:14 +0000
Message-ID: <425460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425460
X-GitHub-Login: BSFishy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When trying to specify values in an `autoDeployCharts` as a path to a yaml file, the following error occurs:

```
       error: undefined variable 'yq-go'
       at /nix/store/xb087rbbnw0fdmx86s8wm86rh7da5afi-source/nixos/modules/services/cluster/k3s/default.nix:43:74:
           42|       readFile (
           43|         pkgs.runCommand "${path}-converted.json" { nativeBuildInputs = [ yq-go ]; } ''
             |                                                                          ^
           44|           yq --no-colors --output-format json ${path} > $out
```

### Steps to reproduce

Specify an auto deploy chart with a path as the values:

```nix
    services.k3s.autoDeployCharts = {
      longhorn = {
        name = "longhorn";
        createNamespace = true;
        targetNamespace = "longhorn-system";
        repo = "https://charts.longhorn.io";
        version = "1.9.0";
        hash = "sha256-xQEQ3Od9EZnGxr2levfQpKgh3Qinet9xhiNM4twALtw=";

        # TODO: i would really like this to be a yaml file
        values = import ./longhorn.nix { };
      };
    };

```

### Expected behaviour

The deployment succeeds

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

My understanding is that this just needs to be changed to `pkgs.yq-go`.

Additionally, I'm on a slightly older commit of unstable, but have manually confirmed that this code is unchanged through commit history on master.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.5, NixOS, 25.05 (Warbler), 25.05.20250327.5e5402e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/xb087rbbnw0fdmx86s8wm86rh7da5afi-source`

### Notify maintainers

@euank @frederictobiasc @marcusramberg @Mic92 @rorosen @wrmilling @yajo 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425460
