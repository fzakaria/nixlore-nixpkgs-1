From: "L-Trump" <L-Trump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages.ipu6-drivers:
Date: Sat, 01 Feb 2025 05:17:29 +0000
Message-ID: <377292.c2628781806@nixpkgs.nixlore.dev>
In-Reply-To: <377292@nixpkgs.nixlore.dev>
References: <377292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377292#issuecomment-2628781806
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should wait for upstream to merge this patch. Overlay for those who want to temporarily fix builds:
```nix
  linuxPackages_latest = pkgs.linuxPackages_latest.extend (_: prev: {
    ipu6-drivers = prev.ipu6-drivers.overrideAttrs (_: _: {
      src = fetchFromGitHub {
        owner = "intel";
        repo = "ipu6-drivers";
        rev = "e2136ae84dac25d6e0be071bda460d852bb975d1";
        hash = "sha256-HLo3gC61+nRUMzonc3d5uwy+OmWQMQkLAGj15Ynbcoc=";
      };
    });
  });

```
