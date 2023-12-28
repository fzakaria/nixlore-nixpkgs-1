From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pianoteq stopped working with Pipewire after upgrade to Nixos-23-11
Date: Thu, 28 Dec 2023 17:16:26 +0000
Message-ID: <277373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277373
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrading from Nixos-22.11 to Nixos-23.11 Pianoteq (both older pianoteq-standard-trial-7.4.1 which I had installed and current pianoteq-stage-trial-8.0.8) stopped working with Pipewire. Option "Pipewire Sound Server" is available in Audio output select box, but choosing it immediately results in "Couldn't open device pipewire: no such device or address (-6)" message. All other sound related things like pavucontrol, and all kind of sound playing and recording applications function normally.

### Additional context
Here is an actual snippet from my nixos config:
```
  sound.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
    systemWide = true;
  };
```
### Notify maintainers

### Metadata
```console
% nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 23.11 (Tapir), 23.11.git.d65bceaee0fbM`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(dvyal): `""`
 - channels(root): `""`
 - channels(test): `""`
 - nixpkgs: `/home/dvyal/nixpkgs`
```
@mausch  @ners

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277373
