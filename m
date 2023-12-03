From: "isiko" <isiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pipewire Microphone detected but no Sound recieved
Date: Sun, 03 Dec 2023 11:46:12 +0000
Message-ID: <271847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271847
X-GitHub-Login: isiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I use Pipewire for my system sound. When I try to use my microphone (e.g. with Discord), the microphone registers normally, but the application does not get any sound data, as if it is muted. I checked, but could not find a setting to mute the microphone. The audio output works fine.

### Steps To Reproduce
1. I am using the following config:
```
security.rtkit.enable = true;
services.pipewire = {
  enable = true;
  alsa.enable = true;
  alsa.support32Bit = true;
  pulse.enable = true;
  jack.enable = true;
};
hardware.pulseaudio.enable = false;
sound.enable = false;
```
2. Open an Application that uses Sound Input (e.g. Discord)
3. All microphones are recognized, but no audio is provided

### Expected behavior
Getting audio from my microphone.

### Additional context
I already posted a [comment in the subreddit](https://www.reddit.com/r/NixOS/comments/166bc10/audio_config_issues_pipewire/), a few people had similar issues there, but no one was able to solve the problem.

EDIT: Here are the logs I get from `journalctl --user -xeu pipewire`
```
Dez 05 10:05:43 laptop systemd[1724]: Started PipeWire Multimedia Service.
░░ Subject: A start job for unit UNIT has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ A start job for unit UNIT has finished successfully.
░░
░░ The job identifier is 22.
Dez 05 10:05:44 laptop pipewire[1734]: [0:00:23.469162195] [1734]  INFO IPAManager ipa_manager.cpp:143 libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
Dez 05 10:05:44 laptop pipewire[1734]: [0:00:23.471618662] [1734]  INFO Camera camera_manager.cpp:298 libcamera v0.0.5
Dez 06 20:40:30 laptop pipewire[1734]: spa.audioadapter: 0x5557f631fcf8: scheduling stopped node
Dez 06 23:20:47 laptop pipewire[1734]: spa.audioadapter: 0x5557f67c4798: scheduling stopped node
Dez 07 21:40:35 laptop pipewire[1734]: spa.audioadapter: 0x5557f66c4858: scheduling stopped node
Dez 09 18:19:19 laptop pipewire[1734]: spa.alsa: front:2: snd_pcm_drop No such device
Dez 09 18:19:19 laptop pipewire[1734]: spa.alsa: front:2: close failed: No such device
Dez 09 18:19:43 laptop pipewire[1734]: pw.core: 0x5557f6162db0: error -2 for resource 67: port_use_buffers(0:0:0) error: No such file or directory
Dez 09 18:19:43 laptop pipewire[1734]: mod.client-node: 0x5557f657db90: error seq:19221 -2 (port_use_buffers(0:0:0) error: No such file or directory)
Dez 09 18:19:43 laptop pipewire[1734]: pw.core: 0x5557f6162db0: error -2 for resource 67: port_use_buffers(0:1:0) error: No such file or directory
Dez 09 18:19:43 laptop pipewire[1734]: mod.client-node: 0x5557f657db90: error seq:19224 -2 (port_use_buffers(0:1:0) error: No such file or directory)
Dez 09 18:19:45 laptop pipewire[1734]: pw.core: 0x5557f6162db0: error -2 for resource 67: port_use_buffers(0:0:0) error: No such file or directory
Dez 09 18:19:45 laptop pipewire[1734]: mod.client-node: 0x5557f657db90: error seq:19385 -2 (port_use_buffers(0:0:0) error: No such file or directory)
Dez 09 18:19:45 laptop pipewire[1734]: pw.core: 0x5557f6162db0: error -2 for resource 67: port_use_buffers(0:1:0) error: No such file or directory
Dez 09 18:19:45 laptop pipewire[1734]: mod.client-node: 0x5557f657db90: error seq:19388 -2 (port_use_buffers(0:1:0) error: No such file or directory)
Dez 09 18:19:49 laptop pipewire[1734]: pw.core: 0x5557f6162db0: error -2 for resource 73: port_use_buffers(0:0:0) error: No such file or directory
Dez 09 18:19:49 laptop pipewire[1734]: mod.client-node: 0x5557f67ba360: error seq:19781 -2 (port_use_buffers(0:0:0) error: No such file or directory)
Dez 09 18:19:49 laptop pipewire[1734]: pw.core: 0x5557f6162db0: error -2 for resource 73: port_use_buffers(0:1:0) error: No such file or directory
Dez 09 18:19:49 laptop pipewire[1734]: mod.client-node: 0x5557f67ba360: error seq:19784 -2 (port_use_buffers(0:1:0) error: No such file or directory)
Dez 09 18:58:27 laptop pipewire[1734]: pw.core: 0x5557f6162db0: error -2 for resource 74: port_use_buffers(0:0:0) error: No such file or directory
Dez 09 18:58:27 laptop pipewire[1734]: mod.client-node: 0x5557f6807480: error seq:20486 -2 (port_use_buffers(0:0:0) error: No such file or directory)
Dez 09 18:58:27 laptop pipewire[1734]: pw.core: 0x5557f6162db0: error -2 for resource 74: port_use_buffers(0:1:0) error: No such file or directory
Dez 09 18:58:27 laptop pipewire[1734]: mod.client-node: 0x5557f6807480: error seq:20489 -2 (port_use_buffers(0:1:0) error: No such file or directory)
Dez 09 18:58:32 laptop pipewire[1734]: pw.core: 0x5557f6162db0: error -2 for resource 70: port_use_buffers(0:0:0) error: No such file or directory
Dez 09 18:58:32 laptop pipewire[1734]: mod.client-node: 0x5557f6807480: error seq:20780 -2 (port_use_buffers(0:0:0) error: No such file or directory)
Dez 09 18:58:32 laptop pipewire[1734]: pw.core: 0x5557f6162db0: error -2 for resource 70: port_use_buffers(0:1:0) error: No such file or directory
Dez 09 18:58:32 laptop pipewire[1734]: mod.client-node: 0x5557f6807480: error seq:20783 -2 (port_use_buffers(0:1:0) error: No such file or directory)
Dez 09 18:59:50 laptop pipewire[1734]: pw.core: 0x5557f6162db0: error -2 for resource 70: port_use_buffers(0:0:0) error: No such file or directory
Dez 09 18:59:50 laptop pipewire[1734]: mod.client-node: 0x5557f62f5e60: error seq:21022 -2 (port_use_buffers(0:0:0) error: No such file or directory)
Dez 09 18:59:50 laptop pipewire[1734]: pw.core: 0x5557f6162db0: error -2 for resource 70: port_use_buffers(0:1:0) error: No such file or directory
Dez 09 18:59:50 laptop pipewire[1734]: mod.client-node: 0x5557f62f5e60: error seq:21025 -2 (port_use_buffers(0:1:0) error: No such file or directory)
```
### Notify maintainers

@Kranzes @K900

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05pre552293.5a09cb4b393d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos, nixos-unstable"`
 - channels(isiko404): `"nixos-stable-23.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271847
