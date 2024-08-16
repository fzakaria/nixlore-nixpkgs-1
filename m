From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild fails due to builder.pl - Possible unintended interpolation of @storeDir in string
Date: Fri, 16 Aug 2024 17:26:56 +0000
Message-ID: <335161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335161
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

As the title suggests, I am trying to rebuild my system with nixos-unstable being at c3aa7b8938b17aebd2deecf7be0636000d62a2b9 commit.

Logs:

```
       > Possible unintended interpolation of @storeDir in string at /nix/store/b8cv67wx64j0m00f49g3qxx1yaz4hmqd-builder.pl line 49.
       > Global symbol "@storeDir" requires explicit package name (did you forget to declare "my @storeDir"?) at /nix/store/b8cv67wx64j0m00f49g3qxx1yaz4hmqd-builder.pl line 49.
       > Execution of /nix/store/b8cv67wx64j0m00f49g3qxx1yaz4hmqd-builder.pl aborted due to compilation errors.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `sudo nixos-rebuild switch`

### Expected behavior

Rebuilds and switches the configuration normally

### Additional context

Even the NixOS ISO can not be built.

### Notify maintainers

Pinging @emilazy @max-privatevoid who touched the nixos-rebuild script a while ago. Also CC @SuperSandro2000 

Though it's more of a builders.pl issue.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.4-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240814.c3aa7b8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.2`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335161
