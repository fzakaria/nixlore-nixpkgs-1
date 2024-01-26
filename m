From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: supercollider: MIDI input fails on Linux
Date: Fri, 26 Jan 2024 17:52:45 +0000
Message-ID: <284069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284069
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When configuring input through a MIDI controller (documented e.g. here https://tidalcycles.org/docs/working-with-patterns/Controller_Input/ under the MIDI section), `sclang` fails with an error message:
```
ALSA lib conf.c:4005:(snd_config_hooks_call) Cannot open shared library libasound_module_conf_pulse.so (/nix/store/isx80s2ph5i03in98r1hyy2zsyw6yin9-alsa-lib-1.2.9/lib/alsa-lib/libasound_module_conf_pulse.so: cannot open shared object file: No such file or directory)
ALSA lib seq.c:935:(snd_seq_open_noupdate) Unknown SEQ default
MIDI (ALSA): could not open ALSA sequencer: No such file or directory
ERROR: Primitive '_InitMIDIClient' failed.
Failed.
RECEIVER:
class MIDIClient (0x3266140) {
  instance variables [19]
    name : Symbol 'MIDIClient'
    nextclass : instance of Meta_MIDIEndPoint (0x32ee180, size=19, set=5)
    superclass : Symbol 'Object'
    subclasses : nil
    methods : nil
    instVarNames : nil
    classVarNames : instance of SymbolArray (0x32662c0, size=5, set=2)
    iprototype : nil
    cprototype : instance of Array (0x3266380, size=5, set=3)
    constNames : nil
    constValues : nil
    instanceFormat : Integer 0
    instanceFlags : Integer 0
    classIndex : Integer 61
    classFlags : Integer 0
    maxSubclassIndex : Integer 61
    filenameSymbol : Symbol '/nix/store/wgmiirxm2lsiprk6m8n68gs44d70x4yz-supercollider-with-plugins-3.13.0/share/SuperCollider/SCClassLibrary/Common/Control/MIDIOut.sc'
    charPos : Integer 212
    classVarIndex : Integer 407
}
CALL STACK:
	MethodError:reportError
		arg this = <instance of PrimitiveFailedError>
	Nil:handleError
		arg this = nil
		arg error = <instance of PrimitiveFailedError>
	Thread:handleError
		arg this = <instance of Thread>
		arg error = <instance of PrimitiveFailedError>
	Object:throw
		arg this = <instance of PrimitiveFailedError>
	Object:primitiveFailed
		arg this = <instance of Meta_MIDIClient>
	Meta_MIDIClient:init
		arg this = <instance of Meta_MIDIClient>
		arg inports = nil
		arg outports = nil
		arg verbose = true
	< closed FunctionDef >
		var on = nil
		var off = nil
		var cc = nil
		var osc = <instance of NetAddr>
	Process:interpretCmdLine
		arg this = <instance of Main>
^^ The preceding error dump is for ERROR: Primitive '_InitMIDIClient' failed.
Failed.
RECEIVER: MIDIClient
```
Most likely, this seems to be related to https://github.com/NixOS/nixpkgs/issues/6860

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start `sclang` and `tidal` as documented under https://tidalcycles.org/docs/working-with-patterns/Controller_Input/, section MIDI
2. Run the code documented there for converting MIDI to OSC
3. See it fail

### Expected behavior
`sclang` sees the MIDI endpoints and allows MIDI input

### Additional context
I verified that the error happens in `supercollider` (`lang/LangPrimSource/SC_AlsaMIDI.cpp`), not in `tidal`.

### Notify maintainers

Will do.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0-8-amd64, Ubuntu, 20.04.6 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.16.1`
 - nixpkgs: `/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284069
