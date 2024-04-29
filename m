From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Occasional Mesa error that breaks graphical acceleration
Date: Mon, 29 Apr 2024 18:23:12 +0000
Message-ID: <307807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307807
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When dealing with more than one checkout of nixpkgs (ex: a unstable + master)  sometimes one may find an error like the following:
```
DRI drivber not from this Mesa build ('24.0.3' vs '24.0.5')
failed to bind extensions
```
That seems to happen when there is a Mesa bump in between your system current nixpkgs commit and the nixpkgs commit of a checkout one is working on.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have graphical app
2. Have your system in a somewhat older nixpkgs revision
3. Run the graphical program built in a newer nixpkgs version
4. You may reproduce this issue

### Expected behavior
All programs should at first try to use the system Mesa through `/run/opengl-driver/lib` for example and if it's not available then use their own, or just crash with a friendly error.

### Screenshots

Example inside of Durden that Xarcan is having this exact issue

![image](https://github.com/NixOS/nixpkgs/assets/15693688/bf23b064-c92a-44d1-8843-4b610b541666)

### Additional context
Add any other context about the problem here.

### Notify maintainers
@primeos @vcunat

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
GitHub: https://github.com/NixOS/nixpkgs/issues/307807
