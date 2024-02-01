From: "MaxSchlueter" <MaxSchlueter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CodeQL can't create Ruby databases
Date: Thu, 01 Feb 2024 12:00:41 +0000
Message-ID: <285533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285533
X-GitHub-Login: MaxSchlueter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
CodeQL can't create Ruby databases because of a dynamically linked executable.

Getting the following error message when trying to create a test database:

```console
max@xps ~/C/g/c/r/q/t/q/analysis ((codeql-cli/v2.16.1)) [2]> codeql test extract --show-extractor-output .
Cleaning out existing /home/max/Code/github.com/codeql/ruby/ql/test/query-tests/analysis/analysis.testproj.
Running database init in /home/max/Code/github.com/codeql/ruby/ql/test/query-tests/analysis.
Running legacy ruby test extraction in /home/max/Code/github.com/codeql/ruby/ql/test/query-tests/analysis.
[2024-02-01 12:55:14] [build-err] Picked up _JAVA_OPTIONS: -Dawt.useSystemAAFontSettings=gasp
[2024-02-01 12:55:16] [build-err] Scanning for files in /home/max/Code/github.com/codeql/ruby/ql/test/query-tests/analysis...
[2024-02-01 12:55:16] [build-err] /home/max/Code/github.com/codeql/ruby/ql/test/query-tests/analysis/analysis.testproj: Indexing files in in /home/max/Code/github.com/codeql/ruby/ql/test/query-tests/analysis...
[2024-02-01 12:55:16] [build-err] Running command in /home/max/Code/github.com/codeql/ruby/ql/test/query-tests/analysis: [/nix/store/8nxbd6aj44w0qfi5a7r5j8m4y027gdri-codeql-2.16.1/codeql/ruby/tools/index-files.sh, /home/max/Code/github.com/codeql/ruby/ql/test/query-tests/analysis/analysis.testproj/working/files-to-index10676602383121601735.list]
[2024-02-01 12:55:16] [build] [2024-02-01 12:55:16] [build-stderr] Could not start dynamically linked executable: /nix/store/8nxbd6aj44w0qfi5a7r5j8m4y027gdri-codeql-2.16.1/codeql/ruby/tools/linux64/extractor
[2024-02-01 12:55:16] [build] [2024-02-01 12:55:16] [build-stderr] NixOS cannot run dynamically linked executables intended for generic
[2024-02-01 12:55:16] [build] [2024-02-01 12:55:16] [build-stderr] linux environments out of the box. For more information, see:
[2024-02-01 12:55:16] [build] [2024-02-01 12:55:16] [ERROR] Spawned process exited abnormally (code 127; tried to run: [/nix/store/8nxbd6aj44w0qfi5a7r5j8m4y027gdri-codeql-2.16.1/codeql/ruby/tools/index-files.sh, /home/max/Code/github.com/codeql/ruby/ql/test/query-tests/analysis/analysis.testproj/working/files-to-index10676602383121601735.list])
[2024-02-01 12:55:16] [build] [2024-02-01 12:55:16] [build-stderr] https://nix.dev/permalink/stub-ld
[2024-02-01 12:55:16] [build-err] A fatal error occurred: Exit status 127 from command: [/nix/store/8nxbd6aj44w0qfi5a7r5j8m4y027gdri-codeql-2.16.1/codeql/ruby/tools/index-files.sh, /home/max/Code/github.com/codeql/ruby/ql/test/query-tests/analysis/analysis.testproj/working/files-to-index10676602383121601735.list]
[2024-02-01 12:55:16] [ERROR] Spawned process exited abnormally (code 2; tried to run: [/nix/store/8nxbd6aj44w0qfi5a7r5j8m4y027gdri-codeql-2.16.1/codeql/ruby/tools/qltest.sh])
A fatal error occurred: Extraction command /nix/store/8nxbd6aj44w0qfi5a7r5j8m4y027gdri-codeql-2.16.1/codeql/ruby/tools/qltest.sh failed with status 2.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@dump_stack

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
max@xps ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.75, NixOS, 24.05 (Uakari), 24.05.20240129.97b17f3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
 - channels(root): `"nixos-21.11pre301044.87807e64a5e, home-manager, nixos-hardware"`
 - channels(max): `""`
 - nixpkgs: `/nix/store/5gc4ncnkzcgma8fl1qabm8v9kj7w68gl-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285533
