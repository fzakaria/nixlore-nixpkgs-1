From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `dafny` is not reproducible
Date: Sun, 24 Nov 2024 20:48:24 +0000
Message-ID: <358804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358804
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A dafny && nix-build '<nixpkgs>' -A dafny --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#dafny && nix build nixpkgs#dafny --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A dafny)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#dafny)
```
## Additional context
```
$> nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive \
	/nix/store/zh56fwlxq2814yk8rdbibrx03sigwxqw-Dafny-4.6.0 /nix/store/zh56fwlxq2814yk8rdbibrx03sigwxqw-Dafny-4.6.0.check \
	| wc -l
24586
$> # similar story at 06e8efb692de7a931f75289e01b6ee410aaf2e74
$> nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive \
	/nix/store/q82vzzyvwv9k9d2fal3vzf8iib0cvm6m-Dafny-4.8.0 /nix/store/q82vzzyvwv9k9d2fal3vzf8iib0cvm6m-Dafny-4.8.0.check \
	| wc -l
24591
```
https://github.com/NixOS/nixpkgs/pull/340877#issuecomment-2382377400 suggests the package isn't even working as intended right now.

## Notify maintainers

@layus

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358804
