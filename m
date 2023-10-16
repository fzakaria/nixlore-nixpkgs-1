From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `hardware.pulseaudio.enable` defaults to false, but I get assertion error if I remove the explicitly-set option from configuration file.
Date: Mon, 16 Oct 2023 04:19:06 +0000
Message-ID: <261320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261320
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In the [NixOS options page](https://search.nixos.org/options), it mentions that `hardware.pulseaudio.enable` is false by default, yet I am supposed to include this option explicitly, or else the rebuild fails.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Remove `hardware.pulseaudio.enable` from the configuration file
2. Try rebuilding the configuration
3. This error shows up:
    > Failed assertions:
       - Using PipeWire as the sound server conflicts with PulseAudio. This option requires `hardware.pulseaudio.enable` to be set to false

### Expected behavior
Should build without any error

### Screenshots
\-

### Additional context
\-

### Notify maintainers
@Mic92
@pennae
@wegank
@Yarny0

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.56, NixOS, 23.11 (Tapir), 23.11pre534806.5e4c2ada4fcd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(ashvith): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261320
