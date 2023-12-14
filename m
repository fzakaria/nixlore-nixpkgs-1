From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Inkscape segmentation fault when exporting to PNG
Date: Thu, 14 Dec 2023 14:59:19 +0000
Message-ID: <274240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274240
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Inkscape crashes if used as a cli tool to convert from SVG to PNG, although the PNG file is generated. Exporting from the GUI works normally.
```console
$ inkscape /tmp/img.svg -o /tmp/img.png
Emergency save activated!
Emergency save completed. Inkscape will close now.
If you can reproduce this crash, please file a bug at https://inkscape.org/report
with a detailed description of the steps leading to the crash, so we can fix it.
** Message: 15:45:39.468: Error: 
 0# Inkscape::Application::crash_handler(int) in /nix/store/88z6x2040fax8gzzw2pvmw96kk8qkpcp-inkscape-1.3.2/bin/../lib/inkscape/libinkscape_base.so.1.3.2.0
 1# 0x00007F9B0644BA70 in /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6
 2# 0x00007F9B070489DA in /nix/store/5pzqljy5fy7rsbrxicrqdlz3hvb25jhr-gtk+3-3.24.38/lib/libgtk-3.so.0
 3# 0x00007F9B07393FEF in /nix/store/5pzqljy5fy7rsbrxicrqdlz3hvb25jhr-gtk+3-3.24.38/lib/libgtk-3.so.0
 4# 0x00007F9B08B20863 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgio-2.0.so.0
 5# 0x00007F9B08B21663 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgio-2.0.so.0
 6# 0x00007F9B08B8976C in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgio-2.0.so.0
 7# 0x00007F9B08B20863 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgio-2.0.so.0
 8# 0x00007F9B08B21663 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgio-2.0.so.0
 9# 0x00007F9B08B7D202 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgio-2.0.so.0
10# 0x00007F9B08B20863 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgio-2.0.so.0
11# 0x00007F9B08B20899 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgio-2.0.so.0
12# 0x00007F9B08917F8B in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libglib-2.0.so.0
13# 0x00007F9B0891AFF7 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libglib-2.0.so.0
14# g_main_context_iteration in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libglib-2.0.so.0
15# g_application_run in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgio-2.0.so.0
16# main in inkscape
17# 0x00007F9B06435FCE in /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6
18# __libc_start_main in /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6
19# _start in inkscape
Segmentation fault (core dumped)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Create an SVG:
```console
echo '<svg height="100" width="100">
  <circle cx="50" cy="50" r="40" stroke="black" stroke-width="3" fill="red" />
</svg>' > /tmp/img.svg
```
2. Convert it:
```console
inkscape /tmp/img.svg -o /tmp/img.png
```
### Expected behavior
Output the PNG file and exit normally.

### Notify maintainers
@jtojnar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.18.1, nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274240
