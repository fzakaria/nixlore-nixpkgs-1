From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paper-plane: crash because of missing GStreamer plugins
Date: Mon, 01 Jul 2024 09:20:56 +0000
Message-ID: <323766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323766
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Application crashes with
```
(paper-plane:61030): GStreamer-Play-ERROR **: 12:09:57.521: GstPlay: 'playbin' element not found, please check your setup
```
when scrolling back chat to images/videos. I'm not really sure what **exactly** triggers a crash, but the project's README says that [certain GStreamer plugins must be present on a system](https://github.com/paper-plane-developers/paper-plane?tab=readme-ov-file#prerequisites) when viewing media.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch `paper-plane`.
2. Open a chat room with images/videos.
3. Encounter a crash

### Expected behavior
No crash.

### Screenshots
Nope.

### Additional context
I've also tried overriding the package locally by adding gst plugins to `buildInputs`, and when it didn't work, to `propagatedBuildInputs` like so:
```nix
    paper-plane = (
      prev.paper-plane.overrideAttrs (
        _: super: {
          propagatedBuildInputs = (super.propagatedBuildInputs or [ ]) ++ [
            prev.gst_all_1.gst-libav
            prev.gst_all_1.gst-plugins-good
          ];
        }
      )
    );
```
but that didn't help.

### Notify maintainers
@Aleksanaa

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.4-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240629.53a702e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/gkw8l7vpf0swfzssi9pldcmrxb6gm07g-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323766
