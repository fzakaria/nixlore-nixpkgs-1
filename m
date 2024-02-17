From: "LogicalOverflow" <LogicalOverflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `isabelle build` fails when generating a document
Date: Sat, 17 Feb 2024 13:01:44 +0000
Message-ID: <289529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289529
X-GitHub-Login: LogicalOverflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using Isablle to build a session with a document output, the build fails with an I/O error. The cause seems to be that some template files (e.g. `lib/texinputs/isabelle.sty`) are copied from the store (as read-only) and then Isabelle attempts to write to these files.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `isabelle mkroot`
2. `isabelle build -D .`

### Expected behavior
For the `isabelle build -D .` invocation to not fail

### Additional context

The root cause seems to be that some files are copied from the store for later modification using [this copy function](https://github.com/seL4/isabelle/blob/19f93d7b5d76559e76a0ae8dc41f3f16a1816b5e/src/Pure/System/isabelle_system.scala#L215) in the end, which copies the file as read-only from the nix-store. The build then dies when it tries to modify the read-only file.

I am not sure what the best fix here is. My first idea would be to just patch the copy function in Isabelle to allow the owner to write to the file when copying a file from the nix-store.

For reference, the output of building a freshly generated session:
```
$ pwd
/tmp/isabelle-example
$ isabelle mkroot

Initializing session "isabelle-example" in "/tmp/isabelle-example"
  creating "ROOT"
  creating "document/root.tex"

Now use the following command line to build the session:

  isabelle build -D .

$ isabelle build -D .
Running isabelle-example ...
Preparing isabelle-example/document ...
I/O error: /tmp/isabelle-example/output/document/isabelle.sty
isabelle-example FAILED (see also "isabelle build_log -H Error isabelle-example")
*** I/O error: /tmp/isabelle-example/output/document/isabelle.sty
Unfinished session(s): isabelle-example
0:00:02 elapsed time
```
### Notify maintainers

@jwiegley @jvanbruegge

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.75, NixOS, 23.11 (Tapir), 23.11.20240127.56911ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(lv): `""`
 - nixpkgs: `/nix/store/xngp51ajwazakjpilwjqk6db4vsg65ga-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289529
