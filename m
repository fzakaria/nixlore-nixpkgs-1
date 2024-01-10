From: "Herschenglime" <Herschenglime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: 20.1.1.720 -> 22.1std.2.922
Date: Wed, 10 Jan 2024 16:33:42 +0000
Message-ID: <277610.c1885196017@nixpkgs.nixlore.dev>
In-Reply-To: <277610@nixpkgs.nixlore.dev>
References: <277610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277610#issuecomment-1885196017
X-GitHub-Login: Herschenglime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Do you also plan on packaging quartus 23.1? I got it to build with an overlay on top of the old 20.1 version in the stable repo with some rehashing, and changes to the url paths as seen here:
```nix
# This file defines overlays
{ inputs, ... }: {
  # This one contains whatever you want to overlay
  # You can change versions, add patches, set compilation flags, anything really.
  # https://nixos.wiki/wiki/Overlays
  modifications = final: prev: {
    # use prev.<something> to access atributes of original package
    quartus-prime-lite = let
      supportedDevices = [
        "Arria II"
        "Cyclone V"
        "Cyclone IV"
        "Cyclone 10 LP"
        "MAX II/V"
        "MAX 10 FPGA"
      ];
      deviceIds = {
        "Arria II" = "arria_lite";
        "Cyclone V" = "cyclonev";
        "Cyclone IV" = "cyclone";
        "Cyclone 10 LP" = "cyclone10lp";
        "MAX II/V" = "max";
        "MAX 10 FPGA" = "max10";
      };

      supportedDeviceIds = assert prev.lib.assertMsg
        (prev.lib.all (name: prev.lib.hasAttr name deviceIds) supportedDevices)
        "Supported devices are: ${
          prev.lib.concatStringsSep ", " (prev.lib.attrNames deviceIds)
        }";
        prev.lib.listToAttrs (map (name: {
          inherit name;
          value = deviceIds.${name};
        }) supportedDevices);

      componentHashes = {
        "arria_lite" = "sha256-FH/UrPnbGCy94GfTR+aw8Lq3X66vw8FWrRutxWyt6Tk=";
        "cyclone" = "sha256-1z84CmdXsa0Mfd8Lip4yg38Gz4XR0P0CA5QiriQMNtY=";
        "cyclone10lp" = "sha256-sueWxLzvcbvEyw5cDpcJZA+vZoW70zhPNBA8CUOoUs4=";
        "cyclonev" = "sha256-77zQXr5SFJH6ZyCmOFeY5aAAoY6NQfg1HRw7DzESaYM=";
        "max" = "sha256-az1I+U2gPp3urYHREvxmFel5NG4Qah1zjF9aPP7/WhM=";
        "max10" = "sha256-4iRwfg8e1X7ZOcJMTfpOYavYmQ90LgqLu6S3fw7BFDc=";
      };

      version = "23.1.0.991";
      versionWithStd =
        "23.1std.0.991"; # there might be a cleaner way to do this but I was in a hurry

      # new download link: https://downloads.intel.com/akdlm/software/acdsinst/23.1std/991/ib_installers/cyclone-23.1std.0.991.qdz
      download = { name, sha256 }:
        prev.fetchurl {
          inherit name sha256;
          # e.g. "20.1.1.720" -> "20.1std.1/720"

          # modified
          url = "https://downloads.intel.com/akdlm/software/acdsinst/${
              prev.lib.versions.majorMinor version
            }std/${
              prev.lib.elemAt (prev.lib.splitVersion version) 3
            }/ib_installers/${name}";
        };
    in prev.quartus-prime-lite.overrideAttrs (oldAttrs: rec {
      src = map download ([
        {
          name = "QuartusLiteSetup-${versionWithStd}-linux.run";
          sha256 = "sha256-EKXf6WQztmVi/641LxvSdKXyTdL+363bPIC8bMpq5NU=";
        }
        {
          name = "QuestaSetup-${versionWithStd}-linux.run";
          sha256 = "sha256-s0cBn3Ucq2/5NOEhmP4pg0oUHI5kzeGijMRtMuH1NDk=";
        }
      ] ++ (map (id: {
        name = "${id}-${versionWithStd}.qdz"; # modified
        sha256 = prev.lib.getAttr id componentHashes;
      }) (prev.lib.attrValues supportedDeviceIds)));
    }); # last line of quartus
  };
}
```
However, for some reason, the updated package wouldn't actually kick in on my system.

Of course, I did all this before I realized that this pull request existed. I'm not sure if the changes here would work with this particular commit, but hopefully it at least saves the work of getting the new hashes.
