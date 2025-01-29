From: "jjpe" <jjpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teams: build failure
Date: Wed, 29 Jan 2025 12:33:01 +0000
Message-ID: <377741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377741
X-GitHub-Login: jjpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The package fails to build

### Steps to reproduce

Put the `teams` pkg in your system config then rebuild; Alternatively execute something like 
```bash 
export NIXPKGS_ALLOW_UNFREE=1;  nix run --impure github:NixOS/nixpkgs/nixpkgs-unstable#teams
```

### Expected behaviour

The pkg build to succeed

### Screenshots

_No response_

### Relevant log output

```console
j@host-config-flakes/cassio❯ export NIXPKGS_ALLOW_UNFREE=1;  nix run --impure github:NixOS/nixpkgs/nixpkgs-unstable#teams                                                                          13:20:49.917898000
error: builder for '/nix/store/irdw8snyaqnrbnlgbs17qdq2vkiqivx9-teams-1.6.00.4464.drv' failed with exit code 1;
       last 3 log lines:
       > Running phase: unpackPhase
       > 959142 blocks
       > chmod: cannot access 'Microsoft\ Teams.app': No such file or directory
       For full logs, run 'nix log /nix/store/irdw8snyaqnrbnlgbs17qdq2vkiqivx9-teams-1.6.00.4464.drv'.
```

### Additional context

Below is the full output of `nix log /nix/store/irdw8snyaqnrbnlgbs17qdq2vkiqivx9-teams-1.6.00.4464.drv` :
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
959142 blocks
chmod: cannot access 'Microsoft\ Teams.app': No such file or directory
```

### System metadata

j@host-config-flakes/cassio❯ nix-shell -p nix-info --run "nix-info -m"                                                                                                                             13:29:30.928525000
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/vg3rs6imxilxn66gf6vb8m98d7ib35f8-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@tricktron 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377741
