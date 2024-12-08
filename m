From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] supercollider: Enable darwin platform support
Date: Sun, 08 Dec 2024 09:34:42 +0000
Message-ID: <353325.c2525559059@nixpkgs.nixlore.dev>
In-Reply-To: <353325@nixpkgs.nixlore.dev>
References: <353325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353325#issuecomment-2525559059
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip @reckenrode!

## Skipping `macdeployqt`

It seems the `macdeployqt` step in the supercollider build was copying all of the dylibs into the `.app`'s `Frameworks` subdirectory and then rewriting the install names to be relative for all the binaries.

I've added a (bit of a hacky) patch that disables the `macdeployqt` step on darwin, which got me past the dylib errors and got a window appearing!

That said, it only stayed open for a couple of seconds before the program aborted with a qtwebengine error.

## `qtwebengine` mmap icu data error

The following error happened as soon as the "help" window browser attempted to open on startup:

```
[1205/215056.686545:ERROR:icu_util.cc(251)] Couldn't mmap icu data file
```

I tried manually specifying `QTWEBENGINE_RESOURCES_PATH` and `QTWEBENGINE_LOCALES_PATH` to the correct places in `qtwebengine` but saw no change in behaviour, however I noticed that setting `QTWEBENGINE_DISABLE_SANDBOX` appeared to get the IDE running successfully. Perhaps the sandbox requires files to be local to a package or something?

Putting this issue aside temporarily as disabling the sandbox appears to work for now...

## built-in plugin errors

The IDE and interpreter are now working nicely, however when I attempt to boot the synth server emits some errors related to plugins:

```console
Booting server 'localhost' on address 127.0.0.1:57110.
ERROR: API version not found: /nix/store/pxd8p11lwbbg3bc3bj2di8waripradcn-supercollider-with-plugins-3.13.0/lib/SuperCollider/plugins/UIUGens.scx
    This file may not be a SuperCollider plugin.

ERROR: API version not found: /nix/store/pxd8p11lwbbg3bc3bj2di8waripradcn-supercollider-with-plugins-3.13.0/lib/SuperCollider/plugins/GrainUGens.scx
    This file may not be a SuperCollider plugin.

ERROR: API version not found: /nix/store/pxd8p11lwbbg3bc3bj2di8waripradcn-supercollider-with-plugins-3.13.0/lib/SuperCollider/plugins/PanUGens.scx
    This file may not be a SuperCollider plugin.

# ... and so on every built-in plugin

ERROR: API version not found: /nix/store/5m3i1j0jjymji4hk1y7m7qmxcava3d9h-supercollider-3.13.0/Applications/SuperCollider.app/Contents/Resources/plugins/UIUGens.scx
    This file may not be a SuperCollider plugin.

ERROR: API version not found: /nix/store/5m3i1j0jjymji4hk1y7m7qmxcava3d9h-supercollider-3.13.0/Applications/SuperCollider.app/Contents/Resources/plugins/GrainUGens.scx
    This file may not be a SuperCollider plugin.

ERROR: API version not found: /nix/store/5m3i1j0jjymji4hk1y7m7qmxcava3d9h-supercollider-3.13.0/Applications/SuperCollider.app/Contents/Resources/plugins/PanUGens.scx
    This file may not be a SuperCollider plugin.

# ... and so on in each resolved symlink location

Number of Devices: 3
   0 : "Mindtrizzle iPhizzle Microphone"
   1 : "MacBook Air Microphone"
   2 : "MacBook Air Speakers"

"MacBook Air Microphone" Input Device
   Streams: 1
      0  channels 1

"MacBook Air Speakers" Output Device
   Streams: 1
      0  channels 2

SC_AudioDriver: sample rate = 48000.000000, driver's block size = 512
SuperCollider 3 server ready.
Requested notification messages from server 'localhost'
localhost: server process's maxLogins (1) matches with my options.
localhost: keeping clientID (0) as confirmed by server process.
exception in GraphDef_Recv: UGen 'Control' not installed.
exception in GraphDef_Recv: UGen 'Control' not installed.
exception in GraphDef_Recv: UGen 'Control' not installed.
# ... one of these ^ seemingly for every plugin
Shared memory server interface initialized
```

Then, attempting to evaluate any basic examples such as:
```sc
{ [SinOsc.ar(440, 0, 0.2), SinOsc.ar(442, 0, 0.2)] }.play;
```

Results in an error like this:

```
-> Synth('temp__0' : 1000)
exception in GraphDef_Recv: UGen 'Control' not installed.
*** ERROR: SynthDef temp__0 not found
FAILURE IN SERVER /s_new SynthDef not found
```

I wonder if this `This file may not be a SuperCollider plugin` error might have something to do with the plugins being wrapped by the `qtWrapAppsHook`? They all have executable permissions which is why I think they automatically get wrapped. Maybe there's some way I should be avoiding wrapping these :thinking: 

---

Any advice on any of the above appreciated! Otherwise I'll have another go at this soon.
