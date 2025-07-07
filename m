From: "stevenpetryk" <stevenpetryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenRGB crashes
Date: Mon, 07 Jul 2025 23:28:26 +0000
Message-ID: <267915.c3046801665@nixpkgs.nixlore.dev>
In-Reply-To: <267915@nixpkgs.nixlore.dev>
References: <267915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267915#issuecomment-3046801665
X-GitHub-Login: stevenpetryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think I have figured out what it takes to get a more recent OpenRGB running, which should solve crashes for y'all. I am also using a fork of OpenRGB specifically because I have annoying RAM sticks that are only supported in someone's GitLab merge request lol.

So here's working OpenRGB on NixOS 25.05.

```nix
  services.hardware.openrgb.enable = true;

  # Use patched OpenRGB that has T-Force Xtreem support (for the RAM)
  # https://gitlab.com/CalcProgrammer1/OpenRGB/-/merge_requests/2622
  services.hardware.openrgb.package = pkgs.openrgb.overrideAttrs (old: {
    src = pkgs.fetchFromGitLab {
      owner = "krysmanta";
      repo = "OpenRGB-ViewSonic";
      rev = "tforce_xtreem";
      sha256 = "sha256-UI0JLiWapuqqdQe4h6XbD6NJn+bopQpivkx6fPxYzaU=";
    };
    # The postPatch in nixpkgs is meant for v0.9 of OpenRGB, but the upstream is
    # more like a 1.1-ish thing, and the udev rules script changed.
    postPatch = ''
      patchShebangs scripts/build-udev-rules.sh
      substituteInPlace scripts/build-udev-rules.sh \
        --replace-fail /usr/bin/env "${pkgs.coreutils}/bin/env"
    '';
  });

  # Pull in changes from https://github.com/NixOS/nixpkgs/commit/63b416944c7821a13bd1aafb86d3df3de6765f0b
  # These two lines can be removed once we're on NixOS 25.11.
  systemd.services.openrgb.after = [ "network.target" ];
  systemd.services.openrgb.wants = [ "dev-usb.device" ];
```

However, you could also very likely get away with the latest OpenRGB since I fixed the `postPatch` script:

```nix
    src = pkgs.fetchFromGitLab {
      owner = "CalcProgrammer1";
      repo = "OpenRGB";
      rev = "release_1.0rc1";
      sha256 = "";
    };
```
