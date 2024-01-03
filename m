From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc 2.37 removed support for `lib/tls` overrides
Date: Wed, 03 Jan 2024 13:48:42 +0000
Message-ID: <278485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278485
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Surfaced by #277694, it appears any application that ships multiple thread-local storage implementations has been broken since #188492 was merged, since it stopped prioritizing the "new" ELF tls variants that used to be packaged in `$lib/lib/tls`.

While most applications now ship these libraries in their default locations, some older applications might still include the legacy tls variant as a default, leading to breakages like mentioned in the PR above.

> Deprecated and removed features, and other changes affecting compatibility:
>
> * The dynamic linker no longer loads shared objects from the "tls"  subdirectories on the library search path or the subdirectory that corresponds to the AT_PLATFORM system name, or employs the legacy AT_HWCAP search  mechanism, which was deprecated in version 2.33.

On my personal machine I could only find that older nvidia drivers shipped with these libraries, but it probably needs to be checked against a full hydra build output to find all the packages that are affected.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `❯ find /nix/store -maxdepth 3 -path "*/lib/tls" -type d`
2. any packages that show up are potentially affected by this change.

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@Ma27 - as the person who made the glibc update PR.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278485
