From: "jrobsonchase" <jrobsonchase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bluetooth-related kernel null pointer dereference
Date: Sun, 31 Mar 2024 20:48:12 +0000
Message-ID: <300547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300547
X-GitHub-Login: jrobsonchase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Saw a stack trace on boot after updating my system nixpkgs to d8fe5e6c92d0d190646fb9f1056741a229980089. USB devices also seemed to stop working, even though they showed up in `lsusb`.

Upstream kernel bugzilla: https://bugzilla.kernel.org/show_bug.cgi?id=218651
Related Arch thread: https://bbs.archlinux.org/viewtopic.php?id=294292

Seems like this impacts 6.6.23 and 6.8.2.

I also noticed a hang on reboot which required me to hard shutdown. It seemed to get through killing all processes and unmounting filesystems, but then hung at the actual "shutdown".

Reverting to 2726f127c15a4cc9810843b96cad73c7eb39e443 (and thus kernel 6.6.22) resolved the issue.

### Screenshots

[dmesg.txt](https://github.com/NixOS/nixpkgs/files/14817586/dmesg.txt)

### Additional context

```
$ uname -a
Linux tarvos 6.6.23 #1-NixOS SMP PREEMPT_DYNAMIC Tue Mar 26 22:22:53 UTC 2024 x86_64 GNU/Linux
```

### Notify maintainers

@K900 
@Ma27 

### Metadata

Pretty sure this isn't terribly helpful:
```console
$ nix run nixpkgs#nix-info
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.18.2, nixpkgs: /nix/store/cb1gs888vfqxawvc65q1dk6jzbayh3wz-source
```

My system nixpkgs is `github:NixOS/nixpkgs/d8fe5e6c92d0d190646fb9f1056741a229980089`.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300547
