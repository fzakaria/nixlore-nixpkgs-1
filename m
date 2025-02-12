From: "Not-a-true-statement" <Not-a-true-statement@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: raysession: launching Jack Connections causes ray_jackpatch.py-wrapped to crash
Date: Wed, 12 Feb 2025 00:43:21 +0000
Message-ID: <381323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381323
X-GitHub-Login: Not-a-true-statement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When i try to launch Jack Connections i get the error that says "SyntaxError: source code string cannot contain null bytes". It fails and falls back to stopped state.

Secondly there is a bug where the session files are only read only. I have to manually make them writable using `chmod u+w -R mySession/`.

### Steps to reproduce

Start application
create session
(i have to manually claim write rights on the session files otherwise i only have read rights)
load the session again
start Jack Connection

### Expected behaviour

To start without the error

### Screenshots

_No response_

### Relevant log output
```console
[tar@nixos:~]$ raysession
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
[ray-daemon]GUI connected at osc.udp://nixos:19595/
[ray-daemon]URL : osc.udp://10.0.0.20:16189/
[ray-daemon]      osc.udp://nixos:16189/
[ray-daemon]ROOT: /home/tar/Ray Sessions
[ray-daemon]Attempting to open /home/tar/Ray Sessions/mySession
[ray-daemon]Commanding smart clients to switch
[ray-daemon]Process has pid: 26577
[ray-daemon]The client "Carla-Multi-Client" at "osc.udp://127.0.0.1:16032/" informs us it's ready to receive commands.

[Carla-Multi-Client-Carla_2]
Carla 2.5.9 started, status:
  Python version: 3.12.8
  Qt version:     5.15.16
  PyQt version:   5.15.10
  Binary dir:     /nix/store/xlis8qa02i7qvbykhv9kf0vkgixnscr7-carla-2.5.9/lib/carla
  Resources dir:  /nix/store/xlis8qa02i7qvbykhv9kf0vkgixnscr7-carla-2.5.9/share/carla/resources

[ray-daemon]Client 'Carla_2' sends gui hidden

[Carla-Multi-Client-Carla_2]
[carla] carla_engine_close: Engine is not initialized
[carla] CarlaNSM::handleReply("/nsm/server/announce", "Howdy, what took you so long?", "RaySession", ":server-control:broadcast:optional-gui:no-save-level:monitor:")
[carla] Carla started via 'RaySession', message: Howdy, what took you so long?
[carla] CarlaNSM::handleOpen("/home/tar/Ray Sessions/mySession/Carla-Multi-Client.Carla_2", "mySession", "Carla-Multi-Client.Carla_2")
libjack.so.0 loaded successfully!

[ray-daemon]Telling all clients that session is loaded...
[ray-daemon]Telling client Carla-Multi-Client that session is loaded.
[ray-daemon]Loaded
[ray-daemon]Done

[Jack Connections-patch_5]
Traceback (most recent call last):
  File "/nix/store/7kx5yrk707axzp6njpyvkr91r4qxhvrl-raysession-0.14.3/share/raysession/src/clients/jackpatch/.ray_jackpatch.py-wrapped", line 4, in <module>
    import main_loop
SyntaxError: source code string cannot contain null bytes
```
### Additional context

I am using realtime kernel through musnix and pipewire with jack enabled.
```
    services.pulseaudio.enable = false;
    hardware.bluetooth.enable = true;
    hardware.bluetooth.powerOnBoot = true;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      jack.enable = true;
      #media-session.enable = true;
    };

    # Realtime kernel
    musnix = {
      enable = true;
      kernel.realtime = true;
      rtcqs.enable = true;
    };
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30-rt30, NixOS, 25.05 (Warbler), 25.05.20250208.a79cfe0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source`

### Notify maintainers

@orivej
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
GitHub: https://github.com/NixOS/nixpkgs/issues/381323
