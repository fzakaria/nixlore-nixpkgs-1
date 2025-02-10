From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teamspeak6-client: Prevents Audio Playback for other Applications
Date: Mon, 10 Feb 2025 18:58:58 +0000
Message-ID: <380970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380970
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Thanks for packaging Teamspeak 6. I discovered a bug that prevents multimedia playback from other programs when Teamspeak is open (connected to a server). It looks like Teamspeak 6 currently addresses audio devices via Alsa only.

This exclusive access to the audio devices means that it is no longer possible to play a video in Firefox, for example. If you then disconnect from the voice server, other programs can play multimedia again.

If you connect to a voice server while a video is playing, the speaker icon appears red, as if you had manually muted other people. However, the audio output in TS6 cannot be reactivated without ending all videos and restarting the client.

It seems that TS6 cannot detect Pipewire correctly and therefore only shows a list of Alsa devices.

---

Running the TS6 client with `steam-run TeamSpeak` can at least partially circumvent the problem. The audio devices then appear with their correct name, just as they are displayed in the volume controls.

Unfortunately, the settings for speech detection (VAD) are no longer saved correctly while running with `steam-run`. If you leave the audio settings page and connect to a server, the detection mode is always reset to _automatic_ (doesn't save the noise gate setting).

TeamSpeak 3 had similar problems when it wasn't switched from Alsa to PulseAudio. It would be ideal if TeamSpeak 6 could support PipeWire directly instead of using a PulseAudio bridge. But given the slow development of the long-running beta client, I don't know if it can do that yet.

### Steps to reproduce

Video Playback doesn't work until TeamSpeak is disconnected/closed.
- Open TeamSpeak 6
- Connect to a voice server … or open audio settings
- Play a video in Browser

Speaker icon is red, can't be unmuted without TS6 restart
- Play a video in browser
- Open TeamSpeak
- Connect to a server

### Expected behaviour

Simultaneous Audio Playback in TeamSpeak and other Programs

### Screenshots

Only Alsa for list of Audio Devices
![Alsa](https://github.com/user-attachments/assets/905694cd-b925-4366-8ce2-cfcd7aa83b0e)

Executed with steam-run
Notice the VAD Mode flips to automatic and any changes to it won't be saved.

![steam-run](https://github.com/user-attachments/assets/793df5be-b896-4931-bfd6-a2714e802a85)

### Relevant log output
```console
$> TeamSpeak

Gtk-Message: 19:53:34.143: Failed to load module "appmenu-gtk-module": 'gtk_module_display_init': /run/current-system/sw/lib/gtk-3.0/modules/libwindow-decorations-gtk-module.so: undefined symbol: gtk_module_display_init
AA alsa_output.usb-SteelSeries_Arctis_Pro_Wireless-00.mono-chat 5
ALSA lib pcm.c:2793:(snd_pcm_open_noupdate) Unknown PCM alsa_output.usb-SteelSeries_Arctis_Pro_Wireless-00.mono-chat
[33340:33340:0210/195340.378469:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 1 times!
AA plughw:1,0 5
AA plughw:1,0 5
pool dtor
zsh: segmentation fault (core dumped)  TeamSpeak
```
### Additional context

- The AA log output appeared when switching to the audio settings.
- The segmentation fault happened when closing the client, does not always occur.

### System metadata
```SH
$> nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250208.a79cfe0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source`
```
### Notify maintainers

@gepbird
@jojosch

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
GitHub: https://github.com/NixOS/nixpkgs/issues/380970
