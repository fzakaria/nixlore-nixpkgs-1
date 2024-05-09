From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `services.networkd-dispatcher` start failed
Date: Thu, 09 May 2024 06:34:11 +0000
Message-ID: <310285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310285
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
Starting Dispatcher daemon for systemd-networkd...
No valid path found for iwconfig
Traceback (most recent call last):
  File "/nix/store/8ljg9dciq5siq63lv5bcsxcyh37wcgxk-networkd-dispatcher-2.2.4/bin/.networkd-dispatcher-wrapped", line 549, in <module>
    init()
  File "/nix/store/8ljg9dciq5siq63lv5bcsxcyh37wcgxk-networkd-dispatcher-2.2.4/bin/.networkd-dispatcher-wrapped", line 546, in init
    main()
  File "/nix/store/8ljg9dciq5siq63lv5bcsxcyh37wcgxk-networkd-dispatcher-2.2.4/bin/.networkd-dispatcher-wrapped", line 537, in main
    mainloop = glib.MainLoop()
               ^^^^^^^^^^^^^
  File "/nix/store/40cddha2iiqzbqd6dpal3rlrgvb4p0yc-python3.11-pygobject-3.48.2/lib/python3.11/site-packages/gi/__init__.py", line 65, in __getattr__
    raise AttributeError(_static_binding_error)
AttributeError: When using gi.repository you must not import static modules like "gobject". Please change all occurrences of "import gobject" to "from gi.repository import GObject". See: https://bugzilla.gnome.org/show_bug.cgi?id=709183
networkd-dispatcher.service: Main process exited, code=exited, status=1/FAILURE
networkd-dispatcher.service: Failed with result 'exit-code'.
Failed to start Dispatcher daemon for systemd-networkd.
```
### Steps To Reproduce

Steps to reproduce the behavior:

1. Use `nixos-unstable`
2. Add `services.networkd-dispatcher.enable = true;` to NixOS config
3. `nixos-rebuild switch`

### Expected behavior

Successfully start.

### Notify maintainers

@onny

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.20240505.25865a4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.0`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/3pif36ks3f56py4wb1dkq6sh0nkf3ygj-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310285
