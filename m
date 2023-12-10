From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ensuring correct environment variables for Haskell packages
Date: Sun, 10 Dec 2023 20:07:14 +0000
Message-ID: <273407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273407
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Shell environment settings required for correct operation of Haskell packages don't seem to be ensured. This report discusses the impact on ALSA sound access. It may be platform dependent to some extent.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `ghci` inside `pkgs.haskellPackages.ghcWithPackages { hpkgs: with hpkgs; [ Euterpea ])`
2. Try to play a sound through MIDI (MIDI must be set up):
```
import Euterpea
playDev 2 $ c 4 qn
```
3. MIDI access fails:
```
ALSA lib conf.c:4005:(snd_config_hooks_call) Cannot open shared library libasound_module_conf_pulse.so (/nix/store/isx80s2ph5i03in98r1hyy2zsyw6yin9-alsa-lib-1.2.9/lib/alsa-lib/libasound_module_conf_pulse.so: cannot open shared object file: No such file or directory)
ALSA lib seq.c:935:(snd_seq_open_noupdate) Unknown SEQ default
Unable to open output device in midiOutRealTime': PortMidi: `Invalid device ID'
Unable to open output device in midiOutRealTime': PortMidi: `Invalid device ID'
Unable to open output device in midiOutRealTime': PortMidi: `Invalid device ID'
Unable to open output device in midiOutRealTime': PortMidi: `Invalid device ID'
Unable to open output device in midiOutRealTime': PortMidi: `Invalid device ID'
```

### Expected behavior
No error message. Instead, you hear a sound.

### Additional context
It works when setting `ALSA_PLUGIN_DIR` `${alsa-plugins}/lib/alsa-lib`

For `$out/bin` executables, this would be solved by setting the environment using `wrapProgram` (e.g. https://github.com/NixOS/nixpkgs/pull/273326, https://github.com/NixOS/nixpkgs/pull/273181 or https://github.com/NixOS/nixpkgs/pull/267069). AFAIK, there is nothing similar for shared objects, and `ghci` would have to be wrapped instead.

Would there be any mechanism that allows collecting the required environment variables and wrap them from `ghcWithPackages`?

### Notify maintainers

Pinging the Haskell team since I don't see specific maintainers in the relevant packages:
@cdepillabout @expipiplus1 @maralorn @ncfavier @sternenseemann

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-88-generic, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273407
