From: "RAVENz46" <RAVENz46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to launch mozc_tool
Date: Tue, 24 Dec 2024 07:18:43 +0000
Message-ID: <367836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367836
X-GitHub-Login: RAVENz46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
## Steps To Reproduce

Steps to reproduce the behavior:
1. Set these option
```nix
# configuration.nix
i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = with pkgs; [ fcitx5-mozc ];
  };
```
or
```nix
# home.nix
i18n.inputMethod = {
    enabled = "fcitx5";
    fcitx5.addons = with pkgs; [ fcitx5-mozc ];
  };
```
2. Launch mozc tools (e.g. Run `/nix/store/s7dhc9nc6cw3bx88pvbar4d7kr2vjys8-mozc-2.30.5544.102/lib/mozc/mozc_tool --mode=config_dialog`)
3. Got error
```shell
F1224 16:10:36.749930    4226 debug_util.cc:55] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: vkkhrdisplay, vnc, minimal, xcb, offscreen, eglfs, minimalegl, linuxfb.

*** Check failure stack trace: ***
    @           0x5ca7f8  absl::lts_20240116::log_internal::LogMessage::SendToLog()
    @           0x5cae89  absl::lts_20240116::log_internal::LogMessageFatal::~LogMessageFatal()
    @           0x43d6be  mozc::gui::DebugUtil::MessageHandler()
    @     0x624e22714bfb  qt_message_print()
fish: Job 1, '/nix/store/s7dhc9nc6cw3bx88pvba…' terminated by signal SIGABRT (Abort)
```

## Expected behavior

Successfully launch configuration tool 

## Metadata
```shell
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.11-hardened1, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`
```

## Notify maintainers
@gebner
@ericsagnes
@pineapplehunter

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367836
