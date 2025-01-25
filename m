From: "dseomn" <dseomn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: itgmania: Segmentation fault - address not mapped at 0x000000000000001c
Date: Sat, 25 Jan 2025 21:56:06 +0000
Message-ID: <376806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376806
X-GitHub-Login: dseomn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I tried to run itgmania on a Debian 12 machine, and it crashed immediately. Note that I already reported this at https://github.com/itgmania/itgmania/issues/599 but haven't gotten any response so I'm reporting it here too in case it's nix-specific.

### Steps to reproduce

1. Install itgmania-0.9.0 from nixpkgs-unstable on Debian 12.
2. Run it.

### Expected behaviour

It shouldn't crash.

### Screenshots

_No response_

### Relevant log output

```console
ITGmania0.9.0-UNKNOWN crash report (build UNKNOWN, 19800101 @ 00:00:00)
--------------------------------------

Architecture:   Unix
Crash reason:   Segmentation fault - address not mapped at 0x000000000000001c
Crashed thread: Main thread

Checkpoints:
Thread: Main thread
        RageFileDriverDirectHelpers.cpp:161 /var/local/media-center/.itgmania/Save/MachineProfile/Stats.xml
        RageFileDriverDirectHelpers.cpp:161 /var/local/media-center/.itgmania/Save/MachineProfile/Edits/newdir.temp.newdir
        RageFileDriverDirectHelpers.cpp:161 /var/local/media-center/.itgmania/Save/MachineProfile/EditCourses/newdir.temp.newdir
        RageFileDriverDirectHelpers.cpp:161 /var/local/media-center/.itgmania/Save/MachineProfile/Screenshots/newdir.temp.newdir
        RageFileDriverDirectHelpers.cpp:161 /var/local/media-center/.itgmania/Save/MachineProfile/Rivals/newdir.temp.newdir
Thread: Decode thread
Thread: Music thread
Thread: Worker thread (MemoryCardWorker)
Thread: Worker thread (/@mc1int/)
Thread: Worker thread (/@mc2int/)

Thread: Main thread
00007ff25900c990: 
000000000084733c: (exe)
000000000084733c: (exe)
00007ff258b36288: 
00007ff258b42c7d: 
000000000084555a: (exe)
0000000000b04b2b: (exe)
00007ff258b4ad88: 
00007ff25900c6aa: 
00007ff25900cc7e: 
00000000008471a9: (exe)
0000000000aaef15: (exe)
00000000005b0dc0: (exe)
00007ff258d43065: 
00007ff258d0c035: 
00000000005b3b5e: (exe)
00007ff2584a6bbc: 
00007ff25842a1fc: 
00007ff25842a2b9: 

Static log:
ITGmania0.9.0-UNKNOWN
Compiled 19800101 @ 00:00:00 (build UNKNOWN)
Log starting 2025-01-19 20:15:12
Command line args (count=1): [[--help]]
Loading window: gtk
OS: Linux ver 060100
Crash backtrace component: x86 custom backtrace
Crash lookup component: dladdr
Runtime library: glibc 2.40
Threads library: NPTL 2.40
libavcodec: 0x3b2564 (3876196)
WARNING: Selected theme '_fallback' not found.  Trying Theme preference default value '_fallback'.
WARNING: Theme preference defaults to '_fallback', which cannot be used.  Trying DefaultTheme preference 'Simply Love'.
WARNING: ReadFile(Save/ThemePrefs.ini): No such file or directory
WARNING: ReadFile(Save/ThemePrefs.ini): No such file or directory
ALSA: Advanced Linux Sound Architecture Driver Version k6.1.0-30-amd64.
ALSA Driver: 0: HDA Intel PCH [PCH], device 0: ALC897 Analog [ALC897 Analog], 1/1 subdevices avail
ALSA Driver: 0: HDA Intel PCH [PCH], device 3: HDMI 0 [65S451], 1/1 subdevices avail
ALSA Driver: 0: HDA Intel PCH [PCH], device 7: HDMI 1 [HDMI 1], 1/1 subdevices avail
ALSA Driver: 0: HDA Intel PCH [PCH], device 8: HDMI 2 [HDMI 2], 1/1 subdevices avail
ALSA Driver: 0: HDA Intel PCH [PCH], device 9: HDMI 3 [HDMI 3], 1/1 subdevices avail
Couldn't load driver ALSA-sw: dsnd_pcm_open(default): No such device or address
Sound driver: Pulse
Lights driver: SystemMessage
Lights driver: Export
Video renderers: 'opengl'
Display: :0 (screen 0)
X server vendor: The X.Org Foundation [1.22.1.9]
Server GLX vendor: (null) [(null)]
Client GLX vendor: (null) [(null)]
WARNING: X11 Protocol error BadWindow (invalid Window parameter) (3) has occurred, caused by request 2,0, resource ID 0
WARNING: X11 Protocol error BadWindow (invalid Window parameter) (3) has occurred, caused by request 2,0, resource ID 0
WARNING: X11 Protocol error BadWindow (invalid Window parameter) (3) has occurred, caused by request 2,0, resource ID 0
WARNING: X11 Protocol error BadWindow (invalid Window parameter) (3) has occurred, caused by request 3,0, resource ID 0
WARNING: X11 Protocol error BadWindow (invalid Window parameter) (3) has occurred, caused by request 139,5, resource ID 0
Language: en
Current renderer: OpenGL
Theme: Simply Love

Partial log:
00:00.163: Display: :0 (screen 0)
00:00.163: X server vendor: The X.Org Foundation [1.22.1.9]
00:00.164: Server GLX vendor: (null) [(null)]
00:00.164: Client GLX vendor: (null) [(null)]
00:00.165: TryVideoMode failed: No visual available for that depth.
00:00.167: WARNING: X11 Protocol error BadWindow (invalid Window parameter) (3) has occurred, caused by request 2,0, resource ID 0
00:00.167: WARNING: X11 Protocol error BadWindow (invalid Window parameter) (3) has occurred, caused by request 2,0, resource ID 0
00:00.168: WARNING: X11 Protocol error BadWindow (invalid Window parameter) (3) has occurred, caused by request 2,0, resource ID 0
00:00.168: WARNING: X11 Protocol error BadWindow (invalid Window parameter) (3) has occurred, caused by request 3,0, resource ID 0
00:00.168: WARNING: X11 Protocol error BadWindow (invalid Window parameter) (3) has occurred, caused by request 139,5, resource ID 0

-- End of report
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-30-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@ftsimas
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
GitHub: https://github.com/NixOS/nixpkgs/issues/376806
