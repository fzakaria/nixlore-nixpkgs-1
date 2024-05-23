From: "moleculezz" <moleculezz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wireplumber extraConfig & extraPackages doesn't seem to be working
Date: Thu, 23 May 2024 16:09:15 +0000
Message-ID: <314029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314029
X-GitHub-Login: moleculezz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to do an ALSA device specific configuration with wireplumber. The code builds, and the files are created in `/nix/store`, but they don't seem to be linked anywhere else on the system and are not being loaded.

I followed this PR to use the new config
[https://github.com/NixOS/nixpkgs/pull/292115](url)

And used this guide as well.
[https://nixos.wiki/wiki/PipeWire#Controlling_the_ALSA_devices](url)

### Steps To Reproduce
Steps to reproduce the behavior:
1. I created the following
```
services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
    wireplumber.enable = true;

    wireplumber.configPackages = [
      (pkgs.writeTextDir "share/wireplumber/wireplumber.conf.d/99-alsa-low-latency.conf" ''
        "monitor.alsa.rules" = [
          {
            matches = [
              { "node.name" = "alsa_input.usb-Focusrite_Scarlett_4i4_4th_Gen_S49C91841831EB-00.*"; }
              { "node.name" = "alsa_output.usb-Focusrite_Scarlett_4i4_4th_Gen_S49C91841831EB-00.*"; }
            ];
            actions = {
              update-props = {
                "audio.rate" = 192000;
                "api.alsa.period-size" = 512;
                "api.alsa.period-num" = 3;
              };
            };
          }
        ];
      '')
    ];

    wireplumber.extraConfig = {
      "98-alsa-low-latency" = {
        "monitor.alsa.rules" = [
          {
            matches = [
              { "node.name" = "alsa_input.usb-Focusrite_Scarlett_4i4_4th_Gen_S49C91841831EB-00.*"; }
              { "node.name" = "alsa_output.usb-Focusrite_Scarlett_4i4_4th_Gen_S49C91841831EB-00.*"; }
            ];
            actions = {
              update-props = {
                "audio.rate" = 192000;
                "api.alsa.period-size" = 512;
                "api.alsa.period-num" = 3;
              };
            };
          }
        ];
      };
    };
  };
```
3. Ran `nixos-rebuild switch` without issues
4. I ran `find /` but only found the files under `/nix/store`
5. Also ran `pw-dump | grep audio.rate` and this also returned empty definitions.

### Expected behavior
I expect the files to be loaded by wireplumber, but they are not.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@hcsch 
@K900 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.2-rt11, NixOS, 24.05 (Uakari), 24.05.20240521.3eaeaeb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/57rsy3z79kvxah2l4j13bjwpsgxkbhby-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314029
