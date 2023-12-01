From: "edgar-vincent" <edgar-vincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: squeezelite service cannot connect to Pulseaudio
Date: Fri, 01 Dec 2023 13:12:00 +0000
Message-ID: <271442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271442
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When enabled and used with Pulseaudio, the `squeezelite` service fails to connect to the sound server.

Relevant log:
```
Nov 19 18:15:29 ev-nixos systemd[1]: Started Software Squeezebox emulator.
Nov 19 18:15:29 ev-nixos squeezelite-pulse[21522]: Failed to create secure directory (//.config/pulse): No such file or directory
Nov 19 18:15:29 ev-nixos squeezelite-pulse[21522]: [18:15:29.260327] pulse_connection_init:140 failed to connect to PulseAudio server: Connection refused
Nov 19 18:15:29 ev-nixos systemd[1]: squeezelite.service: Main process exited, code=exited, status=1/FAILURE
Nov 19 18:15:29 ev-nixos systemd[1]: squeezelite.service: Failed with result 'exit-code'.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the following configuration:
```
  sound.enable = true;
  hardware.pulseaudio.enable = true;
  nixpkgs.config.pulseaudio = true;
  services.squeezelite.enable = true;
  services.squeezelite.pulseAudio = true;
```
3. Run `nixos-rebuild switch`.
4. The aforementioned error appears.

### Expected behavior
`squeezelite` should connect to Pulseaudio.

### Additional context
The systemd service runs with a dynamic user, whose homedir is not writable, much like what is described in this issue: #71362.

### Notify maintainers

@adamcstephens @peterhoeg  Thanks a lot!

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05.20231129.e92039b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271442
