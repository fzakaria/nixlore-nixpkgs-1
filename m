From: "adam-tj" <adam-tj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jellyfin-mpv-shim: SVP intergration failed
Date: Tue, 25 Mar 2025 18:30:37 +0000
Message-ID: <393159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393159
X-GitHub-Login: adam-tj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Jellyfin MPV Shim doesn't integrate itself with SVP. When starting a video the frames are not being interpolated by SVP.

### Steps to reproduce

1. Make sure SVP is enabled in $HOME/.config/jellyfin-mpv-shim/conf.json (should be around line 88)
2. Make sure SVP URL is set to "http://127.0.0.1:9901/" in the config file
3. Make sure SVP socket is set correctly, usually "/tmp/mpvsocket" in the config file
4. Make sure remote control is enabled in SVPManager https://www.svp-team.com/wiki/Manual:Miscellaneous_function#Control_SVP_Remotely
5. Make sure both jellyfin-mpv-shim and SVP are running
6. Cast a video using the Jellyfin Media Player (or web browser) on the PC, alternatively from an Android phone using the Jellyfin App
7. Observe that frames are not interpolated by SVP

### Expected behaviour

Frames are meant to be interpolated by SVP when starting a video

### Screenshots

_No response_

### Relevant log output
```console
2025-03-25 19:07:04,211 [    INFO] player: Using libmpv1 playback backend.
2025-03-25 19:07:04,248 [    INFO] JELLYFIN.jellyfin_apiclient_python.connection_manager: Begin connect
2025-03-25 19:07:04,248 [    INFO] JELLYFIN.jellyfin_apiclient_python.connection_manager: Begin getAvailableServers
2025-03-25 19:07:04,248 [    INFO] JELLYFIN.jellyfin_apiclient_python.connection_manager: connect has 1 servers
2025-03-25 19:07:04,248 [    INFO] JELLYFIN.jellyfin_apiclient_python.connection_manager: begin connect_to_server
2025-03-25 19:07:04,248 [    INFO] JELLYFIN.jellyfin_apiclient_python.api: Sending get request to system/info/public
2025-03-25 19:07:04,251 [    INFO] JELLYFIN.jellyfin_apiclient_python.connection_manager: calling onSuccessfulConnection with server desktop
2025-03-25 19:07:04,251 [    INFO] JELLYFIN.jellyfin_apiclient_python.api: Sending get request to system/info
2025-03-25 19:07:04,260 [    INFO] JELLYFIN.jellyfin_apiclient_python.client: User is authenticated.
2025-03-25 19:07:04,260 [    INFO] JELLYFIN.jellyfin_apiclient_python.ws_client: Websocket url: ws://127.0.0.1:8096/socket?api_key=REDACTED&device_id=2c4ff1ad-fdb3-4c23-8cd9-1eab5d7abd1f
2025-03-25 19:07:04,263 [    INFO] websocket: Websocket connected
2025-03-25 19:07:04,263 [    INFO] JELLYFIN.jellyfin_apiclient_python.ws_client: --->[ websocket ]
Gtk-Message: 19:07:04.410: Failed to load module "appmenu-gtk-module": 'gtk_module_display_init': /run/current-system/sw/lib/gtk-3.0/modules/libwindow-decorations-gtk-module.so: undefined symbol: gtk_module_display_init
2025-03-25 19:07:04,416 [    INFO] clients: Not connected yet, waiting 3 seconds...
2025-03-25 19:07:07,418 [ WARNING] clients: Client is not actually connected. (It does not show in the client list.)
2025-03-25 19:07:07,420 [    INFO] JELLYFIN.jellyfin_apiclient_python.ws_client: ---<[ websocket ]
--<[ session/140262149543008 ]
2025-03-25 19:07:07,420 [    INFO] Jellyfin.jellyfin_apiclient_python.http: --<[ session/140262149543008 ]
2025-03-25 19:07:07,420 [ WARNING] clients: Partially connected. Retrying 1/3.
2025-03-25 19:07:08,420 [    INFO] JELLYFIN.jellyfin_apiclient_python.connection_manager: Begin connect
2025-03-25 19:07:08,420 [    INFO] JELLYFIN.jellyfin_apiclient_python.connection_manager: Begin getAvailableServers
2025-03-25 19:07:08,420 [    INFO] JELLYFIN.jellyfin_apiclient_python.connection_manager: connect has 1 servers
2025-03-25 19:07:08,420 [    INFO] JELLYFIN.jellyfin_apiclient_python.connection_manager: begin connect_to_server
2025-03-25 19:07:08,420 [    INFO] JELLYFIN.jellyfin_apiclient_python.api: Sending get request to system/info/public
2025-03-25 19:07:08,422 [    INFO] JELLYFIN.jellyfin_apiclient_python.connection_manager: calling onSuccessfulConnection with server desktop
2025-03-25 19:07:08,422 [    INFO] JELLYFIN.jellyfin_apiclient_python.api: Sending get request to system/info
2025-03-25 19:07:08,423 [    INFO] JELLYFIN.jellyfin_apiclient_python.client: User is authenticated.
2025-03-25 19:07:08,424 [    INFO] JELLYFIN.jellyfin_apiclient_python.ws_client: Websocket url: ws://127.0.0.1:8096/socket?api_key=REDACTED&device_id=2c4ff1ad-fdb3-4c23-8cd9-1eab5d7abd1f
2025-03-25 19:07:08,425 [    INFO] websocket: Websocket connected
2025-03-25 19:07:08,425 [    INFO] JELLYFIN.jellyfin_apiclient_python.ws_client: --->[ websocket ]
2025-03-25 19:07:08,577 [    INFO] clients: Not connected yet, waiting 3 seconds...
2025-03-25 19:07:11,579 [ WARNING] clients: Client is not actually connected. (It does not show in the client list.)
2025-03-25 19:07:11,585 [    INFO] JELLYFIN.jellyfin_apiclient_python.ws_client: ---<[ websocket ]
--<[ session/140262131575904 ]
2025-03-25 19:07:11,585 [    INFO] Jellyfin.jellyfin_apiclient_python.http: --<[ session/140262131575904 ]
2025-03-25 19:07:11,585 [ WARNING] clients: Partially connected. Retrying 2/3.
2025-03-25 19:07:12,585 [    INFO] JELLYFIN.jellyfin_apiclient_python.connection_manager: Begin connect
2025-03-25 19:07:12,585 [    INFO] JELLYFIN.jellyfin_apiclient_python.connection_manager: Begin getAvailableServers
2025-03-25 19:07:12,585 [    INFO] JELLYFIN.jellyfin_apiclient_python.connection_manager: connect has 1 servers
2025-03-25 19:07:12,585 [    INFO] JELLYFIN.jellyfin_apiclient_python.connection_manager: begin connect_to_server
2025-03-25 19:07:12,585 [    INFO] JELLYFIN.jellyfin_apiclient_python.api: Sending get request to system/info/public
2025-03-25 19:07:12,587 [    INFO] JELLYFIN.jellyfin_apiclient_python.connection_manager: calling onSuccessfulConnection with server desktop
2025-03-25 19:07:12,587 [    INFO] JELLYFIN.jellyfin_apiclient_python.api: Sending get request to system/info
2025-03-25 19:07:12,589 [    INFO] JELLYFIN.jellyfin_apiclient_python.client: User is authenticated.
2025-03-25 19:07:12,589 [    INFO] JELLYFIN.jellyfin_apiclient_python.ws_client: Websocket url: ws://127.0.0.1:8096/socket?api_key=REDACTED&device_id=2c4ff1ad-fdb3-4c23-8cd9-1eab5d7abd1f
2025-03-25 19:07:12,590 [    INFO] websocket: Websocket connected
2025-03-25 19:07:12,591 [    INFO] JELLYFIN.jellyfin_apiclient_python.ws_client: --->[ websocket ]
2025-03-25 19:07:12,593 [    INFO] clients: Not connected yet, waiting 3 seconds...
2025-03-25 19:07:15,595 [    INFO] clients: Actually connected now.

2025-03-25 19:08:04,350 [    INFO] mpv: thumbfast: Clearing trickplay.

2025-03-25 19:08:04,357 [    INFO] mpv: cplayer: ● Video  --vid=1               (hevc 1920x1080 23.976 fps) [default]

2025-03-25 19:08:04,357 [    INFO] mpv: cplayer: ● Audio  --aid=1  --alang=eng  (aac 6ch 48000 Hz) [default]

2025-03-25 19:08:04,357 [    INFO] mpv: cplayer: ○ Audio  --aid=2  --alang=jpn  (aac 2ch 48000 Hz)

2025-03-25 19:08:04,357 [    INFO] mpv: cplayer: ○ Subs   --sid=1  --slang=eng  (hdmv_pgs_subtitle)

2025-03-25 19:08:04,357 [    INFO] mpv: display-tags: File tags:

2025-03-25 19:08:04,357 [    INFO] mpv: display-tags:  Title: citrus_D1

2025-03-25 19:08:04,508 [    INFO] mpv: cplayer: AO: [pipewire] 48000Hz 5.1 6ch floatp

2025-03-25 19:08:04,509 [    INFO] mpv: cplayer: VO: [gpu] 1920x1080 yuv420p10

2025-03-25 19:08:04,572 [    INFO] mpv: cplayer: Track switched:

2025-03-25 19:08:04,572 [    INFO] mpv: cplayer:  ● Video  --vid=1               (hevc [Main 10] 1920x1080 23.976 fps) [default]

2025-03-25 19:08:04,572 [    INFO] mpv: cplayer:  ● Audio  --aid=1  --alang=eng  (aac [LC] 6ch 48000 Hz) [default]

2025-03-25 19:08:04,572 [    INFO] mpv: cplayer:  ○ Audio  --aid=2  --alang=jpn  (aac 2ch 48000 Hz)

2025-03-25 19:08:04,572 [    INFO] mpv: cplayer:  ○ Subs   --sid=1  --slang=eng  (hdmv_pgs_subtitle)

2025-03-25 19:08:04,588 [    INFO] mpv: cplayer: Track switched:

2025-03-25 19:08:04,589 [    INFO] mpv: cplayer:  ● Video  --vid=1               (hevc [Main 10] 1920x1080 23.976 fps) [default]

2025-03-25 19:08:04,589 [    INFO] mpv: cplayer:  ● Audio  --aid=1  --alang=eng  (aac [LC] 6ch 48000 Hz) [default]

2025-03-25 19:08:04,589 [    INFO] mpv: cplayer:  ○ Audio  --aid=2  --alang=jpn  (aac 2ch 48000 Hz)

2025-03-25 19:08:04,589 [    INFO] mpv: cplayer:  ○ Subs   --sid=1  --slang=eng  (hdmv_pgs_subtitle)

2025-03-25 19:08:04,718 [    INFO] trickplay: Collecting trickplay images...
2025-03-25 19:08:04,719 [ WARNING] trickplay: No trickplay data available
2025-03-25 19:08:04,719 [    INFO] trickplay: No chapters available
2025-03-25 19:08:05,198 [   ERROR] mpv: cplayer: Option vf-add: 'vapoursynth' isn't supported.
```
### Additional context

MPV + SVP works for local files. However, they don't work for local files when Jellyfin MPV Shim is running.

Interesting error message:
[   ERROR] mpv: cplayer: Option vf-add: 'vapoursynth' isn't supported.

This does not appear when I use mpv with SVP regularly, this could be the culprit but I don't know why vapoursynth would be suddenly not supported anymore. My mpv is installed as follows: (mpv-unwrapped.wrapper { mpv = mpv-unwrapped.override { vapoursynthSupport = true; }; youtubeSupport = true; })

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 24.11 (Vicuna), 24.11.20250323.f0946fa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/store/sr3gj4wcx3kwy0q5gcxl49ja733bqm7b-source`

### Notify maintainers

@jojosch jellyfin-mpv-shim maintainer
@xddxdd svp maintainer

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
GitHub: https://github.com/NixOS/nixpkgs/issues/393159
