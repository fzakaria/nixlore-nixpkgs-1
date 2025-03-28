From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yabridge: wrapper script bug causing plugin failures and DAW crashes
Date: Fri, 28 Mar 2025 00:22:46 +0000
Message-ID: <393868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393868
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Yabridge was working fine for me under NixOS until I think around 10.2 when it looks like the 64-bit functionality of the old wine64 was rolled directly into the wine binary.  As a result, trying to load my Arturia collection of plugins under Reaper results in the following error and the plugin crashes the DAW:
```
16:27:19 [Piano V3-1CFLPUav] Initializing yabridge version 5.1.1
16:27:19 [Piano V3-1CFLPUav] library:       '/run/current-system/sw/lib/libyabridge-vst3.so'
16:27:19 [Piano V3-1CFLPUav] host:          '/run/current-system/sw/bin/yabridge-host.exe'
16:27:19 [Piano V3-1CFLPUav] plugin:        '/home/nipsy/.wine/drive_c/Program Files/Common Files/VST3/Piano V3.vst3'
16:27:19 [Piano V3-1CFLPUav] plugin type:   'VST3'
16:27:19 [Piano V3-1CFLPUav] realtime:      'yes'
16:27:19 [Piano V3-1CFLPUav] sockets:       '/run/user/1000/yabridge-Piano V3-1CFLPUav'
16:27:19 [Piano V3-1CFLPUav] wine prefix:   '/home/nipsy/.wine'
16:27:19 [Piano V3-1CFLPUav] wine version:  '10.3 (Staging)'
16:27:19 [Piano V3-1CFLPUav]
16:27:19 [Piano V3-1CFLPUav] config from:   '<defaults>'
16:27:19 [Piano V3-1CFLPUav] hosting mode:  'individually, 64-bit'
16:27:19 [Piano V3-1CFLPUav] other options: '<none>'
16:27:19 [Piano V3-1CFLPUav]
16:27:19 [Piano V3-1CFLPUav] Enabled features:
16:27:19 [Piano V3-1CFLPUav] - bitbridge support
16:27:19 [Piano V3-1CFLPUav] - CLAP support
16:27:19 [Piano V3-1CFLPUav] - VST3 support
16:27:19 [Piano V3-1CFLPUav]
16:27:19 [Piano V3-1CFLPUav] [Wine STDERR] /run/current-system/sw/bin/yabridge-host.exe: line 36: /nix/store/6hc8fjw676y05j66mg3npw4q0jdpvahz-wine-wow-staging-10.3/bin/wine64: No such file or directory
16:27:19 [Piano V3-1CFLPUav] The Wine host process has exited unexpectedly. Check the output above for more information.
terminate called without an active exception
```
Looking at the `yabridge-host.exe` script, it allows for WINELOADER to be redefined, conveniently enough.  Since I already run Reaper on my machine via a shell script for Pipewire reasons, my script simply now looks like the following to make things work again (define WINELOADER to point at wine instead of wine64):
```
#!/usr/bin/env zsh

# fix WINELOADER reference
eval export ${$(grep -Eo 'WINELOADER="/nix/store/[^"]+"' /run/current-system/sw/bin/yabridge-host.exe)/wine64\"/wine\"}
export PIPEWIRE_LATENCY=256/48000

/run/current-system/sw/bin/reaper
```
Not sure if this is coming in specifically on the NixOS end or if this is how upstream is currently doing it also.

Fixes the problem for now and I get a working set of plugins again:
```
17:03:51 [Piano V3-024egvxy] Initializing yabridge version 5.1.1
17:03:51 [Piano V3-024egvxy] library:       '/run/current-system/sw/lib/libyabridge-vst3.so'
17:03:51 [Piano V3-024egvxy] host:          '/run/current-system/sw/bin/yabridge-host.exe'
17:03:51 [Piano V3-024egvxy] plugin:        '/home/nipsy/.wine/drive_c/Program Files/Common Files/VST3/Piano V3.vst3'
17:03:51 [Piano V3-024egvxy] plugin type:   'VST3'
17:03:51 [Piano V3-024egvxy] realtime:      'yes'
17:03:51 [Piano V3-024egvxy] sockets:       '/run/user/1000/yabridge-Piano V3-024egvxy'
17:03:51 [Piano V3-024egvxy] wine prefix:   '/home/nipsy/.wine'
17:03:51 [Piano V3-024egvxy] wine version:  '10.3 (Staging)'
17:03:51 [Piano V3-024egvxy]
17:03:51 [Piano V3-024egvxy] config from:   '<defaults>'
17:03:51 [Piano V3-024egvxy] hosting mode:  'individually, 64-bit'
17:03:51 [Piano V3-024egvxy] other options: '<none>'
17:03:51 [Piano V3-024egvxy]
17:03:51 [Piano V3-024egvxy] Enabled features:
17:03:51 [Piano V3-024egvxy] - bitbridge support
17:03:51 [Piano V3-024egvxy] - CLAP support
17:03:51 [Piano V3-024egvxy] - VST3 support
17:03:51 [Piano V3-024egvxy]
17:03:51 [Piano V3-024egvxy] [Wine STDERR] 002c:fixme:winediag:loader_init wine-staging 10.3 is a testing version containing experimental patches.
```
with the first of many of the stream of STDERR messages coming out of wine there at the end as it runs the plugin successfully.

Wine 10.3 sadly still has the UI mouse location issue with yabridge running these plugins where you have to move the plugin window to the top left corner to actually have the mouse be in the correct spot with respect to the elements in the plugin's UI.  But that's been a known problem for awhile now.

### Steps to reproduce

1. Install yabridge.
2. Run 64-bit plugin in your DAW using yabridge.

### Expected behaviour

yabridge-host.exe needs to point at the newly correct executable

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.20, NixOS, 25.05 (Warbler), 25.05.20250325.698214a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/4m21g6b3bq78vn5skaxjmqwg7fnir87j-source`
```
### Notify maintainers

@kira-bruneau

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393868
