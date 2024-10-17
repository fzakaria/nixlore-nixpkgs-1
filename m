From: "Cyber-Syntax" <Cyber-Syntax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Qtile 0.28.1 - python3.12-qtile-extras-0.28.1.drv
Date: Thu, 17 Oct 2024 09:18:52 +0000
Message-ID: <349241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349241
X-GitHub-Login: Cyber-Syntax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Update flake
2. Build nixos
3. Get error
```nix
building the system configuration...
error: builder for '/nix/store/4nv5pwgbc1sccks64gqi907y8b2032hr-python3.12-qtile-extras-0.28.1.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED test/widget/test_tvhwidget.py::test_tvh_widget_not_recording[1-x11-tvh_manager0] - libqtile.command.base.SelectError: Item not available in object, name: tvhw...
       > FAILED test/widget/test_tvhwidget.py::test_tvh_widget_recording[1-x11-tvh_manager0] - libqtile.command.base.SelectError: Item not available in object, name: tvhw...
       > FAILED test/widget/test_tvhwidget.py::test_tvh_widget_popup[1-x11-tvh_manager0] - libqtile.command.base.SelectError: Item not available in object, name: tvhw...
       > FAILED test/widget/test_snapcast.py::test_snapcast_options - cairocffi.CairoError: cairo returned CAIRO_STATUS_PNG_ERROR: b'error occurr...
       > ERROR test/widget/test_animated_image.py::test_default[1-x11] - libqtile.command.base.SelectError: Item not available in object, name: anim...
       > ERROR test/widget/test_animated_image.py::test_multiple_loops[1-x11-widget0] - libqtile.command.base.SelectError: Item not available in object, name: anim...
       > ERROR test/widget/test_animated_image.py::test_stop[1-x11-widget0] - libqtile.command.base.SelectError: Item not available in object, name: anim...
       > ERROR test/widget/test_animated_image.py::test_width_default[1-x11] - libqtile.command.base.SelectError: Item not available in object, name: anim...
       > ERROR test/widget/test_animated_image.py::test_width_no_padding[1-x11-widget0] - libqtile.command.base.SelectError: Item not available in object, name: anim...
       > = 32 failed, 275 passed, 1 skipped, 62 deselected, 2 xfailed, 119 warnings, 5 errors in 95.19s (0:01:35) =
       For full logs, run 'nix log /nix/store/4nv5pwgbc1sccks64gqi907y8b2032hr-python3.12-qtile-extras-0.28.1.drv'.
error: 1 dependencies of derivation '/nix/store/4rjd41ijdffb9j74ayysh9lky6ngk5ya-python3.12-qtile-0.28.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xilpgjwz8yqiwjlsy02nvq4z56dlzvp6-desktops.drv' failed to build
error: 1 dependencies of derivation '/nix/store/snp89xwqp19xp9gy0fw6ps4c2xslamdg-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wcignx2wbg5h9h6v7m77bqmnzlr90dny-nixos-system-nixos-24.11.20241014.a3c0b3b.drv' failed to build
```
4. Check qtile issues:
   - I found similar issues and they were fixed in the dev version:
     - https://github.com/qtile/qtile/issues/4987

### Build log
https://gist.github.com/Cyber-Syntax/1bc096b2ee44672aaf0fca0c0e01bfaa

### Additional context

### Notify maintainers
@Sigmanificient 
@arjan-s 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 6 paths will be fetched (0.76 MiB download, 10.21 MiB unpacked):
  /nix/store/rnndls2fiid1sic81i06dkqjhh24lpvr-file-5.45
  /nix/store/ndqb245cd71hjaggrrlhfmwvflsc7jih-gnu-config-2024-01-01
  /nix/store/70anjdzz5rj9lcamll62lvp5ib3yqzzr-gnumake-4.4.1
  /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
  /nix/store/1r32fki5z5ivgaikgh8pq0r6vz3b0jpj-stdenv-linux
  /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/ndqb245cd71hjaggrrlhfmwvflsc7jih-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/rnndls2fiid1sic81i06dkqjhh24lpvr-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/70anjdzz5rj9lcamll62lvp5ib3yqzzr-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/1r32fki5z5ivgaikgh8pq0r6vz3b0jpj-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0, NixOS, 24.11 (Vicuna), 24.11.20240919.c04d565`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager, nixos, nixpkgs"`
 - nixpkgs: `/home/developer/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349241
