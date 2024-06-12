From: "GsakuL" <GsakuL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (`citrix-workspace`) `selfservice` requests `glib-networking`
Date: Wed, 12 Jun 2024 18:49:20 +0000
Message-ID: <319360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319360
X-GitHub-Login: GsakuL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
(sorry for perhaps using incorrect terminology. I'm not very familiar with Citrix, as I just moved from Windows where it "just works" [not meant angry])
citrix `selfservice` cannot be used "standalone" because of "network issues"

### Steps To Reproduce
Steps to reproduce the behavior:
1. (maybe relevant) enable KDE/Plasma 5, wayland
2. install `citrix-workspace`
   - with `nix-prefetch-url file://...`
3. start `selfservice` (or the "Citrix Workspace")
4. see error `TLS/SSL support not available; install glib-networking`

full config for reference: https://github.com/GsakuL/mynix

### Expected behavior
I can add my wanted workstore endpoint (?) and login within Citrix, and do all my working stuff

### Screenshots
![grafik](https://github.com/NixOS/nixpkgs/assets/6844160/2d6083fc-8e69-4b37-8a3b-87d4ba8e0a52)
after closing the window
![grafik](https://github.com/NixOS/nixpkgs/assets/6844160/b41306a1-ac24-4096-bccf-04332a580045)

### Additional context

(`LANG=C` to make error message english)
```console
[user@system:~]$ LANG=C selfservice

** (selfservice:175914): WARNING **: 20:19:41.179: webkit_settings_set_enable_offline_web_application_cache is deprecated and does nothing.
Could not determine the accessibility bus address

** (selfservice:175914): WARNING **: 20:19:41.187: webkit_settings_set_enable_offline_web_application_cache is deprecated and does nothing.

** (selfservice:175914): WARNING **: 20:19:41.191: webkit_settings_set_enable_offline_web_application_cache is deprecated and does nothing.

** (selfservice:175914): WARNING **: 20:22:34.838: webkit_settings_set_enable_offline_web_application_cache is deprecated and does nothing.

(selfservice:175914): GLib-WARNING **: 20:33:24.311: ../glib/gmain.c:5802: waitid(pid:175952, pidfd=37) failed: No child processes (10). See documentation of g_child_watch_source_new() for possible causes.

(selfservice:175914): GLib-WARNING **: 20:33:24.322: ../glib/gmain.c:5802: waitid(pid:176944, pidfd=69) failed: No child processes (10). See documentation of g_child_watch_source_new() for possible causes.

```

```
sha256sum linuxx64-24.2.0.65.tar.gz
eaeb5d3bd079d4e5c9707da67f5f7a25cb765e19c36d01861290655dbf2aaee4
```
As a workaround, I can open a browser, navigate to the workstore, login, let it find citrix, and click on my apps in the browser, and it opens citrix on my machine.
I can get my work done, and thankfully found some hacks in random Citrix-Docs/pages to fix some annoyances ( https://github.com/GsakuL/mynix/blob/main/modules/home/programs/work.nix ). It's kinda nice that this can be somewhat "nix-yfied", however I'm missing a bunch of "normal" options in my citrix session (which thankfully i don't need). Those would make it perhaps easier to diff config files for the right thing, or at least "get it set somehow".

I already did `storebrowse -C ~/Downloads/receiverconfig.cr` with my appropiate `cr` however, this did not change anything, since it seems to be hung up on `glib-networking` as a whole.

### Notify maintainers
@michaeladler 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11.20240607.051f920`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/3dr5pyja36lvvrszhzffww1jwyrx6i09-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319360
