From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Quartus Lite Missing Dependency
Date: Tue, 16 Jan 2024 21:41:42 +0000
Message-ID: <281402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281402
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any network related option like `feedback` on Quartus fails with the following error:
```shell
XPCOMGlueLoad error for file /nix/store/fsbnm1zzj87ahajdhnqcp5p0w5aii4a7-firefox-121.0/lib/firefox/libmozsandbox.so:
/nix/store/q4flsi0gjzj53gixfmqhihlnv54flpn6-quartus-prime-lite-unwrapped-22.1std.2.922/quartus/linux64/libstdc++.so.6: version `GLIBCXX_3.4.26' not found (required by /nix/store/fsbnm1zzj87ahajdhnqcp5p0w5aii4a7-firefox-121.0/lib/firefox/libmozsandbox.so)
Couldn't load XPCOM.
```
Which tells me quartus can not communicate with firefox for some reason. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install quartus-prime-lite
2. From toolbar click help
3. Click on feedback

### Expected behavior
Open a feedback form.

### Additional context
It is not a deal-breaker for me however there might be other users affected by it since IP store might also not work. Though, I haven't tested it.

### Notify maintainers
@kwohlfahrt 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0, NixOS, 24.05 (Uakari), 24.05.20240108.317484b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281402
