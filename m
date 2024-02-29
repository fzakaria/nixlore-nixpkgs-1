From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linphone recording does not work, possibly due to no mkv support in mediastreamer2
Date: Thu, 29 Feb 2024 18:05:49 +0000
Message-ID: <292373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292373
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Linphone has a feature that will record the conversation. It does not work on my system. According the log, it is because the MKV support was not compiled in:
```
2024-02-29 07:41:36:809 [linphone/qt] MESSAGE QT: "Start recording call:" CallModel(0x59873f0)
2024-02-29 07:41:36:809 [linphone/liblinphone] MESSAGE MS2AudioStream::startRecording(): output file /home/foo/Documents/linphone/captures/2024->
2024-02-29 07:41:36:809 [linphone/mediastreamer] ERROR Cannot record in mkv format, not supported in this build.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install linphone and configure a SIP account
2. Start a call and click the "record" icon in the upper right hand corner.
3. End the call and a popup will indicate that the recording was saved.
4. Click the popup and it will take you to ~/Documents/linphone/captures, where there will be no recordings.
5. If verbose logs are enabled, ~/.local/share/linphone/logs will contain a message similar to the one above.

### Expected behavior
When using the record call feature, an audio file of the call should be stored in the captures folder.

### Additional context
I searched for the text "Cannot record in mkv format, not supported in this build." and did not find it in linphone-desktop but rather in the mediastreamer2 repository. In the mediastreamer2 project, there is a --enable-matroska configure switch that may resolve the issue?

### Notify maintainers

@jluttine

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.76, NixOS, 23.11 (Tapir), 23.11.20240201.25e3d4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292373
