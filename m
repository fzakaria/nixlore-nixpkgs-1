From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: {emojione, hackneyed} builds hang on Darwin
Date: Fri, 20 Sep 2024 20:55:01 +0000
Message-ID: <343351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343351
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Build any of the above on Darwin
2. Watch the build hang after a few minutes

### Build log

Similar issues across all three when they try to run Inkscape on the desktop during the build phase. Additional failures come from Fontconfig. Always ends in a builder hang.

Typical errors (from emojione).

```
Fontconfig error: No writable cache directories
File path /dev/shm/0036-20e3.png includes directory that doesn't exist. Skipping.
File path /dev/shm/0038-20e3.png includes directory that doesn't exist. Skipping.
File path /dev/shm/0037-20e3.png includes directory that doesn't exist. Skipping.
File path /dev/shm/0039-20e3.png includes directory that doesn't exist. Skipping.
File path /dev/shm/1f004.png includes directory that doesn't exist. Skipping.
File path /dev/shm/1f0cf.png includes directory that doesn't exist. Skipping.
2024-09-20 20:48:12.728 .inkscape-wrapped[996:2589192] +[NSXPCSharedListener endpointForReply:withListenerName:replyErrorCode:]: an error occurred while attempting to obtain endpoint for listener 'ClientCallsAuxiliary': Connection interrupted
2024-09-20 20:48:12.728 .inkscape-wrapped[995:2589188] +[NSXPCSharedListener endpointForReply:withListenerName:replyErrorCode:]: an error occurred while attempting to obtain endpoint for listener 'ClientCallsAuxiliary': Connection interrupted
2024-09-20 20:48:12.729 .inkscape-wrapped[994:2589181] +[NSXPCSharedListener endpointForReply:withListenerName:replyErrorCode:]: an error occurred while attempting to obtain endpoint for listener 'ClientCallsAuxiliary': Connection interrupted
2024-09-20 20:48:12.730 .inkscape-wrapped[997:2589200] +[NSXPCSharedListener endpointForReply:withListenerName:replyErrorCode:]: an error occurred while attempting to obtain endpoint for listener 'ClientCallsAuxiliary': Connection interrupted
2024-09-20 20:48:12.731 .inkscape-wrapped[998:2589198] +[NSXPCSharedListener endpointForReply:withListenerName:replyErrorCode:]: an error occurred while attempting to obtain endpoint for listener 'ClientCallsAuxiliary': Connection interrupted
2024-09-20 20:48:12.731 .inkscape-wrapped[999:2589199] +[NSXPCSharedListener endpointForReply:withListenerName:replyErrorCode:]: an error occurred while attempting to obtain endpoint for listener 'ClientCallsAuxiliary': Connection interrupted
make: *** [Makefile:117: build/svg-bw/0039-20e3.svg] Trace/BPT trap: 5
make: *** [Makefile:117: build/svg-bw/0037-20e3.svg] Trace/BPT trap: 5
make: *** [Makefile:117: build/svg-bw/0038-20e3.svg] Trace/BPT trap: 5
make: *** [Makefile:117: build/svg-bw/0036-20e3.svg] Trace/BPT trap: 5
make: *** [Makefile:117: build/svg-bw/1f004.svg] Trace/BPT trap: 5
make: *** [Makefile:117: build/svg-bw/1f0cf.svg] Trace/BPT trap: 5```

### Notify maintainers

@abbradar 
@somasis 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343351
