From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virt-viewer: Audio doesn't work
Date: Mon, 18 Nov 2024 00:19:16 +0000
Message-ID: <356839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356839
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Audio playback seems to be broken with virt-viewer in nixpkgs dc460ec76. When I try to play audio in a VM, I don't hear anything. I see the following lines in virt-viewer's output:
```
(virt-viewer:5129): GSpice-CRITICAL **: 00:06:36.336: connect_channel: assertion 'p->rchannel == NULL' failed

(virt-viewer:5129): GSpice-WARNING **: 00:06:36.355: (../src/spice-session.c:2333):spice_session_channel_new: runtime check failed: (s->playback_channel == NULL)

(virt-viewer:5129): GSpice-CRITICAL **: 00:06:36.356: connect_channel: assertion 'p->pchannel == NULL' failed

(virt-viewer:5129): GSpice-WARNING **: 00:06:44.332: (../src/spice-session.c:2333):spice_session_channel_new: runtime check failed: (s->playback_channel == NULL)

(virt-viewer:5129): GSpice-CRITICAL **: 00:06:44.332: connect_channel: assertion 'p->pchannel == NULL' failed
```

This output and the issue were both absent in nixpkgs 1925c603f1. 

## Steps To Reproduce

Steps to reproduce the behavior:

1. Start virt-viewer and attempt to play audio in the guest
2. Observe the lack of audio and presence of error output

## Additional context

I am using pipewire.

## Metadata

> Please insert the output of running `nix-shell -p nix-info --run "nix-info -m"` below this line 

I'm using flakes so I don't think these commands work.

## Notify maintainers

@Atemu @7c6f434c 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356839
