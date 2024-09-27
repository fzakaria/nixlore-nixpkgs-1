From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us-6.2.0.1855 fails to display "Schedule" window and sidebar stuck "Loading sidebar"
Date: Fri, 27 Sep 2024 18:59:39 +0000
Message-ID: <344931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344931
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Zoom 6.2.0 includes a UI redesign. After login clicking the "Schedule" icon in the main window should display a dialog but none is visible. Instead a window seems to appear and immediately disappear (possibly crashing). No error is shown or printed to the console. The sidebar panel also seems to be stuck in "loading" mode and spin endlessly.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start Zoom
2. Login
3. In the main window notice the "Loading sidebar" message that spins endlessly
4. Click the "Schedule" icon
5. A window to schedule a new meeting should appear but none is visible

### Expected behavior
In the case of the sidebar, some information should be shown or at best the spinner should stop.
The "Schedule" icon should open a new window but none is shown.

### Screenshots
![screenshot_2024-09-27_20-32-54_210376969](https://github.com/user-attachments/assets/377eeb42-b287-4a4f-b252-68d1e8f25f89)

### Additional context
Version 6.2.0 seems to include a new set of binaries. There is now a `ZoomWebviewHost` file in `/opt/zoom`.
This file has the following missing dependencies:
```
(...)
	libcef.so => not found
	libffmpeg.so => not found
(...)
	libQt5Gui.so.5 => not found
	libQt5Core.so.5 => not found
```

of which `libcef.so` is bundled in `/opt/zoom/cef`
Qt is also bundled under `/opt/zoom/Qt/lib/`.

and wasn't patched for NixOS:

```
Could not start dynamically linked executable: ./ZoomWebviewHost
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

I wasn't able to test this but it's possible that this component is required for the above functionality.

### Notify maintainers

@danbst @tadfisher 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.7, NixOS, 24.05 (Uakari), 24.05.git.5c0e82d553a9M`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/var/nixpkgs-channels/nixos`
```
But I'm using the latest [zoom-us 6.2.0.1855](https://github.com/NixOS/nixpkgs/commit/9b25ef61b50af7c6873a3f05960d15b5c6e5e9af) recipe from unstable because the stable version of Zoom requested to be updated today.
I also tried installing the latest Zoom version (6.2.2.2028) but the symptoms are identical to 6.2.0.1855.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344931
