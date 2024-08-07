From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gstreamer: can't play or view metadata of some wavpack files
Date: Wed, 07 Aug 2024 16:58:57 +0000
Message-ID: <333033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333033
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Title. Fedora 40 on a live usb can do it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have some wavpack files
2. Try to play them with a gstreamer based player or try to view metadata with a gstreamer based tool
3. Fail to play or see metadata.

### Expected behavior
Wavpack files play fine and their metadata is viewable

### Additional context
Encoded with -hhx3 --allow-huge-tags and tags, using wavpack's own official encoder.

I set the GST_PLUGIN_SYSTEM_PATH_1_0 the following way, using home-manager on my nixos installation, got the example from https://github.com/NixOS/nixpkgs/issues/195936#issuecomment-1278954466 : 
```
systemd.user.sessionVariables = {
		# https://github.com/NixOS/nixpkgs/issues/53631
			# Fixes Kooha, Clapper
			GST_PLUGIN_SYSTEM_PATH_1_0 = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
				pkgs.gst_all_1.gstreamer.out
				pkgs.gst_all_1.gst-plugins-base
				pkgs.gst_all_1.gst-plugins-good
				pkgs.gst_all_1.gst-plugins-bad
				pkgs.gst_all_1.gst-plugins-ugly
				pkgs.gst_all_1.gst-libav
				pkgs.gst_all_1.gst-vaapi
				pkgs.pkgsi686Linux.gst_all_1.gst-plugins-base
				pkgs.pkgsi686Linux.gst_all_1.gst-plugins-good
				pkgs.pkgsi686Linux.gst_all_1.gst-plugins-bad
				pkgs.pkgsi686Linux.gst_all_1.gst-plugins-ugly
				pkgs.pkgsi686Linux.gst_all_1.gst-vaapi
				pkgs.pkgsi686Linux.gst_all_1.gst-libav
			];
	};

```

### Notify maintainers
@ttuegel @matthewbauer @lilyinstarlight 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.1-zen1, NixOS, 24.05 (Uakari), 24.05.20240803.a633d89`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/yn1kfi4crnla2cq4mj0rcyvafnnzw8xc-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333033
