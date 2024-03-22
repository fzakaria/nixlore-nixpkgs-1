From: "mjjs" <mjjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pipewire not applying extra config after upgrade
Date: Fri, 22 Mar 2024 20:13:32 +0000
Message-ID: <298158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298158
X-GitHub-Login: mjjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After I migrated from using `environment.etc."pipewire<...>"` to `services.pipewire.extraConfig`, (see https://github.com/NixOS/nixpkgs/pull/282377) Pipewire isn't applying the configuration I have defined in my nix config. In my case, I am trying to create a null sink.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Define a null sink in the configuration file (see below)
2. Run `nixos-rebuild switch`
3. Possibly reboot. (not sure if necessary)
4. Observe no null sink being created (for example with `pactl list short sinks`)

### Expected behavior
A null sink should be created.

### Additional context
My Pipewire configuration is as follows:
```nix
  environment.systemPackages = with pkgs; [
    pulseaudio
  ];

  # Enable sound with pipewire.
  sound.enable = true;

  # Optional but recommended
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.pipewire.extraConfig.pipewire = {
    "10-obs-only-sink" = {
        context.objects = [
            {
                factory = "adapter";
                args = {
                    factory.name     = "support.null-audio-sink";
                    node.name        = "OBS-only";
                    media.class      = "Audio/Sink";
                    node.description = "Output for OBS";
                    audio.position   = "FL,FR";
                };
            }
        ];
    };
  };


```
And before the upgrade the sink part was
```nix
  environment.etc."pipewire/pipewire.conf.d/10-obs-only-sink.conf".text = ''
  {
    "context.objects" = [
        {
            factory = "adapter",
            args = {
                "factory.name"     = "support.null-audio-sink",
                "node.name"        = "OBS-only",
                "media.class"      = "Audio/Sink",
                "node.description" = "Output for OBS",
                "audio.position"   = "FL,FR"
            }
        }
    ]
  }
  '';
```
I can see the config files are being created:
```
$ ls -1 /etc/pipewire/pipewire.conf.d
10-obs-only-sink.conf
```
and Pipewire seems to recognise them as well:
```
$ pw-config 
{
  "config.path": "/nix/store/xhq6515qr3sk5kd83jgs3k3gn3q1mvks-pipewire-1.0.4/share/pipewire/pipewire.conf",
  "override.2.0.config.path": "/etc/pipewire/pipewire.conf.d/10-obs-only-sink.conf",
}
```
Let me know if you need any extra information.
### Notify maintainers

@k900
@hcsch since it was your PR

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05pre600876.20f77aa09916`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - channels(mjs): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298158
