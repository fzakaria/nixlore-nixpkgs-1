From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bat
Date: Fri, 24 Nov 2023 13:03:12 +0000
Message-ID: <269631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269631
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. have a filesystem that doesn't accept non-utf8 characters
2. build `bat` (i.e. `nix build nixpkgs#bat --rebuild`)

### Build log

```
failures:

---- file_with_invalid_utf8_filename stdout ----
thread 'file_with_invalid_utf8_filename' panicked at tests/integration_tests.rs:1594:49:
can create temporary file: Os { code: 84, kind: Uncategorized, message: "Invalid or incomplete multibyte or wide character" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    file_with_invalid_utf8_filename

test result: FAILED. 109 passed; 1 failed; 0 ignored; 0 measured; 15 filtered out; finished in 0.18s

error: test failed, to rerun pass `--test integration_tests`
```

### Additional context

I think that this is a known issue with ZFS and darwin. There is precedent for this kind of issue in #205780 + #205846 and the consensus seems to be that it is acceptable to just disable such tests. Also, see #269506.

I have verified that adding `--skip=file_with_invalid_utf8_filename` to `checkFlags` fixes the issue.

### Notify maintainers

@dywedir
@lilyball
@zowoq
@SuperSandro2000

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269631
