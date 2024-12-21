From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zed-editor: Build remote server
Date: Sat, 21 Dec 2024 00:18:52 +0000
Message-ID: <366966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366966
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Zed the editor supports remote editing: https://zed.dev/docs/remote-development

Upstream has decided that they should download binaries from the internet, which is obviously not great.

They do support prepopulating `~/.zed_server` with the executable on your own: https://zed.dev/docs/remote-development#initializing-the-remote-server (the actual naming seems to be in the style of `zed-remote-server-stable-0.161.2`, not what the docs say).

One could create the dot-files with home-manager or something, but first one needs the actual binary.

Could the zed-editor in nixpkgs be adjusted to also build the zed remote server?

Even better would be if `"upload_binary_over_ssh": true` were to use the NixOS-built remote server, and not download it from zed.dev

How to build the remote server: set `ZED_BUILD_REMOTE_SERVER=1` when building Zed  (from https://github.com/zed-industries/zed/issues/21078#issuecomment-2495321180).

## Steps To Reproduce

Steps to reproduce the behavior:

1. start zed, use `projects: open remote` to connect to a NixOS machine
2. observe `~/.zed_server` on the remote machine

## Expected behavior

All binaries reproducibly built, safe, auditable, customizable, and so on. The usual Nix goodness.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.64, NixOS, 24.11 (Vicuna), 24.11.20241213.314e12b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/0xbni69flk8380w0apw4h640n37wn1i9-source`

## Notify maintainers

@GaetanLepage
@niklaskorz

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366966
