From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rofi-screenshot: obscure error when $HOME/Pictures/Screenshots does not exist
Date: Tue, 10 Sep 2024 23:05:37 +0000
Message-ID: <341113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341113
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Ensure $HOME/Pictures/Screenshots does not exist
2. nix-shell -p rofi-screenshot --run rofi-screenshot
3. Select any option that writes  a still image to a file
4. Select region (if required by above choice).

Note: requires recent nixpkgs master to avoid  #340898

### Expected behavior

Should create directory and create file in directory with screenshot.

### Screenshots

Instead we get this obscure IO error that is very confusing.
```
[image2 @ 0x2467540] Could not open file : /home/brian/Pictures/Screenshots/11-09-2024 08:53:22.png
[vost#0:0/png @ 0x2469cc0] Error submitting a packet to the muxer: Input/output error
[out#0/image2 @ 0x2466980] Error muxing a packet
```
### Additional context

Not sure if this is a rofi-screenshot issue (maybe it should create the directory) and or ffcast issue (it is generating the confusing error).

Error disappears if the directory is created.

### Notify maintainers

@zopieux @sikmir

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Was using this version of nixpkgs:
```console
> git show
commit 112a3994f9e4da56646d8b69aceba8eafb1689e2 (HEAD -> master, origin/master, origin/HEAD)
Merge: 3fbbeae6f93e c6fa7e48fee0
Author: Nick Cao <nickcao@nichi.co>
Date:   Tue Sep 10 17:45:08 2024 -0400

    keycloak: 25.0.4 -> 25.0.5 (#341062)
> nix-build  . -A rofi-screenshot
> ./result/bin/rofi-screenshot
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341113
