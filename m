From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TraceFS on NixOS
Date: Mon, 10 Mar 2025 16:45:09 +0000
Message-ID: <388743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388743
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tracefs is a special-purpose filesystem in Linux used for tracing filesystem and kernel operations.

This was added to the kernel back in 2015 to replace `debugfs`. For security reasons, some system do not mount `debugfs` at all. Tracefs reduces the attack surface by allowing to trace without mounting debugfs. Additionally it provides features not supported by `debugfs` (such as calls for `mkdir` and `rmdir`. [^1]

On NixOS, we currently mount `debugfs` by default.

## Distro support

Debian and Arch Linux both enable this by default.
RHEL 8 and later, they enable tracefs by default. [^2]

## Sample config

Tracefs can be enabled as easily by:

```nix
  fileSystems."/sys/kernel/tracing" = {
    device = "tracefs";
    fsType = "tracefs";
  };
```

[^1]: https://lkml.iu.edu/hypermail/linux/kernel/1501.2/03623.html
[^2]: https://access.redhat.com/solutions/5914171

---
GitHub: https://github.com/NixOS/nixpkgs/issues/388743
