From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: incus: (with enabled incus ui) Uploading an ISO in the web UI hangs on "Validating ISO"
Date: Fri, 08 Mar 2024 23:37:58 +0000
Message-ID: <294376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294376
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This is in unstable.
When attempting to upload an ISO in the web UI, it hangs on Validating ISO. The ISO is never successfully uploaded.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set   ```virtualisation.incus.enable = true;
  virtualisation.incus.ui.enable = true; ```
2. Go to create a new VM from the Incus web UI.
3. Choose to upload ISO.

### Expected behavior
The ISO would be uploaded normally.

### Additional context
The Upload ISO interface says "Some image formats need to be modified in order to work with LXD." but the mention of "LXD" should have been patched to "Incus". Not sure if this is related.

By my admission it's probably not the right way to do it, but I had created a derivation to build the incus UI using the patches from zabbly/incus github atop the 0.6 version of the lxd ui. In this version, the ISO upload feature works, and "LXD" is replaced with "Incus" correctly. If it helps, you can find it here:
https://github.com/cmspam/incusui-nix/tree/main

I also really wish that the nix package in unstable for incus was designed in a more override-friendly way (separate unwrapped like in 23.11 for example). The way it is currently, I have not found any way to override versions and so on.

### Notify maintainers
@aanderse @adamcstephens @jnsgruk @megheaiulian @mkg20001

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294376
