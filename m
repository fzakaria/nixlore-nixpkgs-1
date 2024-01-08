From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing mainProgram for netcat
Date: Mon, 08 Jan 2024 11:01:40 +0000
Message-ID: <279582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279582
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```ShellSession
$ nix run nixpkgs#netcat
error: unable to execute '/nix/store/97d8jwmwbx6a8q7i85d52rh7a2vk59zr-libressl-3.8.2-nc/bin/libressl': No such file or directory
```

### Expected behavior

Should execute `netcat` binary.

### Additional context

Apparently, `netcat` is an alias of `nc` output of `libressl` so we cannot just add `meta.mainProgram` to the derivation.

### Notify maintainers

maintainers: @thoughtpolice @fpletz 

@matthewbauer switched `netcat` from `netcat-openbsd` to `libressl.nc` in 76999cc40e6c4cbfe817b3b6f125ece999ae9b73

### Metadata

Nixpkgs: 46ae0210ce163b3cba6c7da08840c1d63de9c701

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279582
