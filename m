From: "jsmpereira" <jsmpereira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenRGB crashes
Date: Fri, 22 Aug 2025 07:37:47 +0000
Message-ID: <267915.c3213391292@nixpkgs.nixlore.dev>
In-Reply-To: <267915@nixpkgs.nixlore.dev>
References: <267915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267915#issuecomment-3213391292
X-GitHub-Login: jsmpereira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get OpenRGB to detect my Sapphire RX 7800 XT Nitro+ on NixOS 25.05 with the above, using latest. 

I did however need to adjust `rev = "release_candidate_1.0rc1";`.

My working configuration:
```nix
hardware.i2c.enable = true;
services.hardware.openrgb.enable = true;
services.hardware.openrgb.package = pkgs.openrgb.overrideAttrs (old: {
    src = pkgs.fetchFromGitLab {
      owner = "CalcProgrammer1";
      repo = "OpenRGB";
      rev = "release_candidate_1.0rc1";
      sha256 = "";
    };

    # The postPatch in nixpkgs is meant for v0.9 of OpenRGB, but the upstream is
    # more like a 1.1-ish thing, and the udev rules script changed.
    postPatch = ''
      patchShebangs scripts/build-udev-rules.sh
      substituteInPlace scripts/build-udev-rules.sh \
        --replace-fail /usr/bin/env "${pkgs.coreutils}/bin/env"
    '';
  });
```

Thank you so much @stevenpetryk 🙇
