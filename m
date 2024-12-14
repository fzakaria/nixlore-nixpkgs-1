From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Inkscape crashes on start-up when wacom tablet is plugged
Date: Sat, 14 Dec 2024 11:37:38 +0000
Message-ID: <365168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365168
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Whenever  I've plugged in my wacom intuos tablet and start Inkscape, it crashes with a stack trace like this:
```
<pre>
 0# Inkscape::Application::crash_handler(int) in /nix/store/hlx6sfmsxwfw1vfbgx00mj7jwxkx2mw0-inkscape-1.3.2/bin/../lib/inkscape/libinkscape_base.so.1.3.2.0
 1# 0x00007F8ABD447620 in /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/libc.so.6
 2# Gdk::Device::get_source() const in /nix/store/fi8q32kj3m5hn1fznfif13092v7czx01-gtkmm-3.24.9/lib/libgdkmm-3.0.so.1
 3# 0x00007F8AC1B64EE5 in /nix/store/hlx6sfmsxwfw1vfbgx00mj7jwxkx2mw0-inkscape-1.3.2/bin/../lib/inkscape/libinkscape_base.so.1.3.2.0
 4# Inkscape::DeviceManagerImpl::DeviceManagerImpl() in /nix/store/hlx6sfmsxwfw1vfbgx00mj7jwxkx2mw0-inkscape-1.3.2/bin/../lib/inkscape/libinkscape_base.so.1.3.2.0
 5# Inkscape::DeviceManager::getManager() in /nix/store/hlx6sfmsxwfw1vfbgx00mj7jwxkx2mw0-inkscape-1.3.2/bin/../lib/inkscape/libinkscape_base.so.1.3.2.0
....

```If I unplug the tablet and then start Inkscape it starts normally and then if I plug-in the tablet after Inkscape has started it works ok, I mean I can use the tablet in Inkscape without problems.

## Steps To Reproduce

1. Plug the tablet
2. start inkscape
3. it crashes

## Expected behavior

It should work without crashing.

## Metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.3, NixOS, 24.11 (Vicuna), 24.11.20241210.a0f3e10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-23.11, nixos-hardware, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/rhn4fkh7hqjlqs9j6naaq623qpl62yz0-source`

inkscape --version
Inkscape 1.3.2 (091e20ef0f, 2023-11-25)

## Notify maintainers

@jtojnar

---

Note for maintainers: Please tag this issue in your PR.

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365168
