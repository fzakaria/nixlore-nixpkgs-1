From: "szcharlesji" <szcharlesji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mongodb: Does not build with Nix Darwin
Date: Mon, 05 May 2025 00:02:01 +0000
Message-ID: <404246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404246
X-GitHub-Login: szcharlesji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Mongodb cannot build on macOS with Nix Darwin

### Steps to reproduce

add `pkgs.mongodb` to system packages and do `darwin-rebuild switch`

### Expected behaviour

Successful build and install

### Screenshots

_No response_

### Relevant log output
```console
error: builder for '/nix/store/95xqsz1l5i1q2s6g26ypz6j3nfgd3yh2-mongodb-7.0.16.drv' failed with exit code 2;
       last 25 log lines:
       >       |      ^
       > src/mongo/util/functional.h:309:6: note: candidate template ignored: could not match 'const unique_function<Signature>' against 'const mongo::SSLX509Name::Entry'
       >   309 | bool operator==(std::nullptr_t, const unique_function<Signature>& rhs) noexcept {
       >       |      ^
       > 4 errors generated.
       > scons: *** [build/nixos/mongo/db/repl/election_reason_counter_gen.o] Error 1
       > 4 errors generated.
       > scons: *** [build/nixos/mongo/db/query/optimizer/cascades/memo.o] Error 1
       > 4 errors generated.
       > scons: *** [build/nixos/mongo/db/query/optimizer/utils/memo_utils.o] Error 1
       > 4 errors generated.
       > scons: *** [build/nixos/mongo/db/repl/repl_set_request_votes.o] Error 1
       > 4 errors generated.
       > scons: *** [build/nixos/mongo/db/commands/kill_op_cmd_base.o] Error 1
       > 4 errors generated.
       > scons: *** [build/nixos/mongo/db/timeseries/bucket_catalog/reopening.o] Error 1
       > scons: building terminated because of errors.
       > build/nixos/mongo/db/pipeline/abt/utils.o failed: Error 1
       > build/nixos/mongo/db/repl/election_reason_counter.o failed: Error 1
       > build/nixos/mongo/db/repl/election_reason_counter_gen.o failed: Error 1
       > build/nixos/mongo/db/query/optimizer/cascades/memo.o failed: Error 1
       > build/nixos/mongo/db/query/optimizer/utils/memo_utils.o failed: Error 1
       > build/nixos/mongo/db/repl/repl_set_request_votes.o failed: Error 1
       > build/nixos/mongo/db/commands/kill_op_cmd_base.o failed: Error 1
       > build/nixos/mongo/db/timeseries/bucket_catalog/reopening.o failed: Error 1
       For full logs, run:
         nix log /nix/store/95xqsz1l5i1q2s6g26ypz6j3nfgd3yh2-mongodb-7.0.16.drv
error: 1 dependencies of derivation '/nix/store/cf0gvz49jnql494b515ivinllg76ga0k-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6yy8dfqsx6qcj68v436l8fa51b49yv6g-darwin-system-25.05.760a11c.drv' failed to build
```
### Additional context

_No response_

### System metadata
```
nix % nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/qmm7hgw60vp7vj9lma95hl329d0j3n6n-source`
```
### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/404246
