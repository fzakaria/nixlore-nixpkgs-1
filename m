From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.ddterm: Unable to find GJS
Date: Sun, 03 Dec 2023 02:59:53 +0000
Message-ID: <271803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271803
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`gnomeExtensions.ddterm` is unable to find `gjs`, and thus fails to luanch.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `gnomeExtensions.ddterm`[^1]
2. Run `journalctl -f` to watch system logs
3. Open ddterm with the keybinding or default desktop entry

### Expected behavior
`ddterm` launches normally

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

- My full NixOS config can be found [here](https://github.com/TheRealGramdalf/.dotsv2/tree/568136241ebbb1a7a3d3f85dd159fd5cf4d65010), permalinked to the config I used when submitting the bug report. If this is a configuration issue, input is appreciated.
    - I updated my `flake.lock` before testing
- No extension remnants (from manually installed extensions) exist at `~/.local/share/gnome-shell/extensions/`
- See https://github.com/NixOS/nixpkgs/pull/269211 for recent changes
```console
[gramdalf@aerwiar:~]$ journalctl -f
Dec 02 18:50:35 aerwiar com.github.amezin.ddterm[36123]: /nix/store/mv737px41bw9bzhf4nrwhm6c8rks6nls-gnome-shell-extension-ddterm-48/share/gnome-shell/extensions/ddterm@amezin.github.com/bin/.com.github.amezin.ddterm-wrapped: line 13: exec: gjs: not found
Dec 02 18:50:35 aerwiar .gnome-shell-wr[28648]: JS ERROR: Failed to toggle ddterm by keybinding: Error: com.github.amezin.ddterm: subprocess terminated without registering on D-Bus
                                                start/terminated<@file:///home/gramdalf/.nix-profile/share/gnome-shell/extensions/ddterm@amezin.github.com/ddterm/shell/service.js:179:23
                                                @resource:///org/gnome/shell/ui/init.js:21:20
Dec 02 18:50:35 aerwiar .gnome-shell-wr[28648]: JS ERROR: /home/gramdalf/.nix-profile/share/gnome-shell/extensions/ddterm@amezin.github.com/bin/com.github.amezin.ddterm: GLib.Error g-spawn-exit-error-quark: Child process exited with code 127
                                                wait_check/</<@file:///home/gramdalf/.nix-profile/share/gnome-shell/extensions/ddterm@amezin.github.com/ddterm/shell/subprocess.js:126:36
                                                @resource:///org/gnome/shell/ui/init.js:21:20
```
### Notify maintainers

@piegamesde

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[gramdalf@aerwiar:~]$ nix-shell -p nix-info --run "nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.2, NixOS, 24.05 (Uakari), 24.05.20231129.e92039b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

[^1]: If this is a configuration issue, my full config (permalinked to the time I tested it last) is located here: https://github.com/TheRealGramdalf/.dotsv2/tree/568136241ebbb1a7a3d3f85dd159fd5cf4d65010

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271803
