From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.qiskit
Date: Tue, 23 Apr 2024 17:16:31 +0000
Message-ID: <306328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306328
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```
nix build github:NixOS/nixpkgs#python3Packages.qiskit 
```

### Build log
```
error: Package ‘python3.11-qiskit-aer-0.13.3’ in /nix/store/93gkbbwymjn8ib4lrij4vc74mry01dm0-source/pkgs/development/python-modules/qiskit-aer/default.nix:151 is marked as broken, refusing to evaluate.
```

### Additional context
Regrettably, `python3Packages.qiskit` has been broken for some time now. Presently, attempts to build it result in failure due to its dependency `qiskit-aer` being marked as broken. Conversely, when `qiskit-aer` is marked as not broken, the build fails due to incompatibility of `qiskit-terra` with the current Python version, as indicated by the error message:
```
qiskit-terra-0.25.1 not supported for interpreter python3.11
```

Significant changes have occurred within the internal structure of the Qiskit project, as outlined in the release notes for version [0.46.0](https://docs.quantum.ibm.com/api/qiskit/release-notes/0.46#0460) and [1.0.0](https://docs.quantum.ibm.com/api/qiskit/release-notes/1.0#100), along with the corresponding [migration guide](https://docs.quantum.ibm.com/api/migration-guides/qiskit-1.0-installation):

> As announced in previous releases (for more details see the [0.44.0](https://docs.quantum.ibm.com/api/qiskit/release-notes/0.44#0440), [0.45.3](https://docs.quantum.ibm.com/api/qiskit/release-notes/0.45#prelude), and [0.46.0](https://docs.quantum.ibm.com/api/qiskit/release-notes/0.46#prelude) release notes, along with this [blog post](https://research.ibm.com/blog/qiskit-application-modules)) with the 1.0 release we’re completing a transition to have a single `qiskit` package exposing only the core SDK (what was previously `qiskit-terra`). This means that for releases >= 1.0.0, we have stopped using the `qiskit-terra` package and will only be publishing `qiskit`.

However, the [updates in nixpkgs](https://github.com/NixOS/nixpkgs/commits/d685a78d51b57ecff7b5068321e7e5f3eec5ed0b/pkgs/development/python-modules/qiskit/default.nix) that reflect these releases merely incremented the version and hash values without adjusting the packaging itself, as evidenced by the commits [0.41.1 -> 0.45.1](https://github.com/NixOS/nixpkgs/commit/045061e1ea0bbbf01d0fd56dbacc681c0e88609d) and [0.45.1 -> 1.0.1](https://github.com/NixOS/nixpkgs/commit/e8aa34739fe5dd8287945c0dfac10d469e94c61d).


It appears that we need to make some substantial changes to the packaging in order to align with the new structure from the upstream project.

### Notify maintainers
@drewrisinger
@pandaman64
@mweinelt (did the last view updates)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306328
