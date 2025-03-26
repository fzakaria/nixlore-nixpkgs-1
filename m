From: "llego" <llego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.pkgs.silero-vad on aarch64-linux
Date: Wed, 26 Mar 2025 20:59:45 +0000
Message-ID: <393505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393505
X-GitHub-Login: llego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Adding `services.wyoming.satellite` results in the following error

```
       error: attribute 'propagatedBuildInputs' missing
       at /nix/store/4m21g6b3bq78vn5skaxjmqwg7fnir87j-source/nixos/modules/services/home-automation/wyoming/satellite.nix:27:7:
           26|     propagatedBuildInputs =
           27|       oldAttrs.propagatedBuildInputs
             |       ^
           28|       # for audio enhancements like auto-gain, noise suppression
```

This is my config:
```
services.wyoming.satellite = {
    enable = true;
    name = "Kökets Wyoming Satellite";
    user = username;
    uri = "tcp://0.0.0.0:10700";
    sounds.awake = builtins.fetchurl {
      url = "https://github.com/rhasspy/wyoming-satellite/raw/master/sounds/awake.wav";
      sha256 = "6b25dd2abaf7537865222ca9fd6e14fbf723458526fb79bbe29d8261d1320724";
    };
    sounds.done = builtins.fetchurl {
      url = "https://github.com/rhasspy/wyoming-satellite/raw/master/sounds/done.wav";
      sha256 = "bc5c914bfa860a77fa9d88ac2d96601adfede578cf146637ec98b5688911a951";
    };
    extraArgs = [
      "--debug"
      "--wake-word-name=ok_nabu"
      "--wake-uri=tcp://127.0.0.1:10400"
      "--name 'Kökets Wyoming Satellite'"
      "--mic-command 'arecord -D plughw:CARD=ArrayUAC10,DEV=0 -r 16000 -c 1 -f S16_LE -t raw'"
      "--snd-command 'aplay -D sysdefault:CARD=vc4hdmi1 -r 22050 -c 1 -f S16_LE -t raw'"
      "--wake-uri 'tcp://127.0.0.1:10400'"
      "--wake-word-name 'ok_nabu'"
      "--event-uri 'tcp://127.0.0.1:10500'"
      "--vad-threshold=0.5"
    ];
  };
```

The build for `services.wyoming.openwakeword` succeeds. 
 
It should be noted that building  `pkgs.wyoming-satellite` **succeeds**. But still the build for `services.wyoming.satellite` fails, even though `pkgs.wyoming-satellite` is included in the flake. 

Note also that I included `pkgs.alsa-utils` in the flake.
 
```
  # System packages
  environment.systemPackages = with pkgs; [
    ...
    wyoming-satellite
    wyoming-openwakeword
    alsa-utils
  ];
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
❯nh os switch
> Building NixOS configuration
warning: Git tree '/home/llego/nixconfig' is dirty
error:
       … while calling the 'head' builtin
         at /nix/store/4m21g6b3bq78vn5skaxjmqwg7fnir87j-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/4m21g6b3bq78vn5skaxjmqwg7fnir87j-source/lib/modules.nix:927:9:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          928|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/4m21g6b3bq78vn5skaxjmqwg7fnir87j-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/4m21g6b3bq78vn5skaxjmqwg7fnir87j-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.wyoming-satellite.serviceConfig':

       … while evaluating definitions from `/nix/store/4m21g6b3bq78vn5skaxjmqwg7fnir87j-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.wyoming-satellite.script':

       … while evaluating definitions from `/nix/store/4m21g6b3bq78vn5skaxjmqwg7fnir87j-source/nixos/modules/services/home-automation/wyoming/satellite.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'propagatedBuildInputs' missing
       at /nix/store/4m21g6b3bq78vn5skaxjmqwg7fnir87j-source/nixos/modules/services/home-automation/wyoming/satellite.nix:27:7:
           26|     propagatedBuildInputs =
           27|       oldAttrs.propagatedBuildInputs
             |       ^
           28|       # for audio enhancements like auto-gain, noise suppression
```

### Additional context

I’m on nixos-unstable. I also tried on nixos-24.11, but then I got some error about pysilero-vad being broken…

Thanks for making this into a service! Would be perfect for my raspberry pi 5!

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.51, NixOS, 25.05 (Warbler), 25.05.20250325.698214a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/4m21g6b3bq78vn5skaxjmqwg7fnir87j-source`

### Notify maintainers

@mweinelt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393505
