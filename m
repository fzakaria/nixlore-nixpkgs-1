From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Geary's WebkitGTK bwrap sandboxing crashes
Date: Thu, 09 Jan 2025 19:06:03 +0000
Message-ID: <372459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372459
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When trying to open up any email in geary, the app crashes. bwrap seems to fail when trying to access `/usr/local/share`, so we probably have a wrong bwrap config OOTB.
The flatpak works fine, disabling the sandbox with `export WEBKIT_DISABLE_SANDBOX_THIS_IS_DANGEROUS=1` also fixes the issue, but that's obviously a terrible idea.

## Steps To Reproduce

Open any email on geary with a configured account on GNOME.

## Additional context
```
➜  ~ geary                                                                                                                                                                                                         
Hspell: can't run gzip -dc '/nix/store/rj33i89v9r2kpdhv3783ajf6dk0nxhii-hspell-1.4/share/hspell/hebrew.wgz.prefixes'.
Hspell: can't run gzip -dc '/nix/store/rj33i89v9r2kpdhv3783ajf6dk0nxhii-hspell-1.4/share/hspell/hebrew.wgz.prefixes'.
*[wrn] 19:54:40.0893 geary:application-certificate-manager.vala:58: No GCR slot URIs found, GCR certificate pinning unavailable
bwrap: Can't find source path /usr/local/share: Permission denied
![err] 19:54:49.0634 [no domain]:Failed to fully launch dbus-proxy: Child process exited with code 1

gzip: stdout: Broken pipe

gzip: stdout: Broken pipe
fish: Job 1, 'geary' terminated by signal SIGTRAP (Trace or breakpoint trap)
```
## Metadata

## Notify maintainers

@jtojnar @uninsane

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372459
