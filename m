From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xorg.xkeyboardconfig: altwin:swap_ralt_rwin option not built or working
Date: Wed, 10 Jul 2024 17:47:32 +0000
Message-ID: <326154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326154
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using `setxkbmap -option altwin:swap_ralt_rwin`, no option is applied.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install X11 and start a session
2. run `setxkbmap -option altwin:swap_ralt_rwin` in a terminal
3. Observe that the keymap isn't changed

### Expected behavior
Alt_R and Super_R should be swapped.

### Additional context
I am not sure if this bug is properly located here or if it should go upstream. I think that the problem is that the rule exists but is not built - if you look at `symbols/altwin`, you'll see the rule for `swap_ralt_rwin`, but that rule doesn't appear anywhere in the `build` directory after running the build for the `xorg.xkeyboardconfig` package.

After install, the rule is in `share/X11/xkb/symbols/altwin`, but not referenced in `share/X11/xkb/rules/evdev` or `evdev.lst`.

It looks like this option does not appear in the `rules` directory of the source which, if I understand the xkeyboard-config build correctly, is probably why it's not showing up in the rules output.

It's possible that this is in fact a feature request to add the patch which other distributions evidently have to enable this, since I see many reports online of people using this option successfully.

### Notify maintainers
@lovek323 (listed maintainer) @trofi (last person to upgrade xkeyboard-config version)

### Metadata


```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.31, NixOS, 24.05 (Uakari), 24.05beta142.d12251ef6e8e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326154
