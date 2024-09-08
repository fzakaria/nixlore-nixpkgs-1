From: "alejandro-angulo" <alejandro-angulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: swaync cannot download album art
Date: Sun, 08 Sep 2024 23:18:33 +0000
Message-ID: <340623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340623
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
swaync isn't able to fetch album art

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use an MPRIS client that sets `mrpis:artUrl` to some http(s) link (spotifyd in my case)
2. Enable the mpris widget for swaync
3. Observe that album art isn't shown in the UI

### Expected behavior
swaync should have fetched the album art

### Screenshots
![2024-09-08T23:03:28+00:00](https://github.com/user-attachments/assets/64d73430-5037-4b6e-8542-7f3730932493)

### Additional context
According to [this upstream issue](https://github.com/ErikReider/SwayNotificationCenter/issues/310), file downloads should work if you install `gvfs` but I see that's already included in `buildInputs`. I patched the build a bit to get some extra debug information with [this commit](https://github.com/alejandro-angulo/nixpkgs/commit/b178c0450c37bd6bd4fb1a4010a0323fe5007007) .

When I run with those patches applied I notice a message mentioning TLS suport isn't available.

```
❯ env G_MESSAGES_DEBUG=all ./result/bin/swaync
... SNIP ...
** (swaync:3820358): DEBUG: 16:08:30.205: mpris_player.vala:335: Could not download album art for Spotifyd (TLS support is not available). Using fallback...
```
I did some research and a similar issue was fixed with [this PR](https://github.com/NixOS/nixpkgs/pull/324559). I tried adding `glib-networking` to `buildInputs` but that didn't seem to fix the issue. I also stumbled across [this doc](https://github.com/jtojnar/nixpkgs/blob/master/doc/languages-frameworks/gnome.section.md#gio-modules-ssec-gnome-gio-modules) and I noticed some other packages call `wrapProgram` to add `glib-networking` to `GIO_EXTRA_MODULES` but I didn't have any luck with that either.

### Notify maintainers
@berbiche @PedroHLC 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.11 (Vicuna), 24.11.20240904.ad416d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.0pre20240807_cfe66dbe`
 - nixpkgs: `/nix/store/6inj491lsap4ia7mmvn2gbh53jb27zq0-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340623
