From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber extraConfig & extraPackages doesn't seem to be working
Date: Thu, 23 May 2024 16:24:34 +0000
Message-ID: <314029.c2127574681@nixpkgs.nixlore.dev>
In-Reply-To: <314029@nixpkgs.nixlore.dev>
References: <314029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314029#issuecomment-2127574681
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what's happening in this case is that your matchers are not matching anything. POSIX extended regular expression matchers need to start with a `~`, otherwise WirePlumber will try to match characters like `.*` literally. See https://pipewire.pages.freedesktop.org/wireplumber/daemon/configuration/modifying_configuration.html#working-with-rules.
I think you'd want
```
services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
    wireplumber.enable = true;

    wireplumber.extraConfig = {
      "98-alsa-low-latency" = {
        "monitor.alsa.rules" = [
          {
            matches = [
              { "node.name" = "~alsa_input.usb-Focusrite_Scarlett_4i4_4th_Gen_S49C91841831EB-00.*"; }
              { "node.name" = "~alsa_output.usb-Focusrite_Scarlett_4i4_4th_Gen_S49C91841831EB-00.*"; }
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
[
Sadly WirePlumber doesn't have a config dump feature yet](https://gitlab.freedesktop.org/pipewire/wireplumber/-/issues/589), unlike PipeWire. You can find out if you're configs are being used though by determining the PID of the WirePlumber daemon with `systemctl --user status wireplumber.service` and then looking at the environment variables with `tr '\0' '\n' < /proc/<pid>/environ`. `XDG_DATA_DIRS` is the environment variable with which your config files will be passed to WirePlumber. `nix why-depends <store-path>` or `nix-tree /run/current-system/` searching for `wireplumber` could also help.
