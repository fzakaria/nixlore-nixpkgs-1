From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: html5 drag and drop doesn't work x11 kde/plasma6
Date: Tue, 21 May 2024 08:14:43 +0000
Message-ID: <313336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313336
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I am on nixos unstable on kde plasma and I install firefox via nix-shell as
```
$ nix shell nixpkgs#firefox
$ which firefox
/nix/store/fypz1h78smaq2qsizi0w4rr6xwkqq7r1-firefox-126.0/bin/firefox
```
`services.desktopManager.plasma6.enable = true;`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install firefox (mine says 126.0 (64-bit))
	```
	readlink -f $(which firefox)
	/nix/store/fypz1h78smaq2qsizi0w4rr6xwkqq7r1-firefox-126.0/bin/firefox
	```
2. Install kde plasma 6, switch to x11 on sddm.
3. go to
	- https://developer.mozilla.org/en-US/docs/Web/API/HTMLElement/drag_event
	- https://sortablejs.github.io/Sortable/#grid
	- https://lukasoppermann.github.io/html5sortable/index.html
	- one of the above urls and try to drag an element.
4. fails to drag the element

### Expected behavior
Expect the element can be dragged/dropped.

### Additional context
I am on kde plasma 6, using x11 not wayland.
Drag drop on the same plasma6 x11 works in microsoft-edge (or chrome/chromium).

Works on kde plasma6 wayland.
But sadly I cannot use wayland because of a different issue with the external monitor going to sleep on laptop lid close. [here](https://invent.kde.org/plasma/powerdevil/-/merge_requests/76#note_387562)

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.20240515.33d1e75`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/0qd773b63yg8435w8hpm13zqz7iipcbs-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313336
