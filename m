From: "VolanDeVovan" <VolanDeVovan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Sun, 31 Aug 2025 23:57:38 +0000
Message-ID: <412324.c3240508715@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3240508715
X-GitHub-Login: VolanDeVovan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if it works out of the box currently, but I use it with this setup
This solution is inspired by the current thread."

```

{ pkgs, lib, ... }:
{
  virtualisation.containers.enable = true;

  virtualisation.podman = {
    enable = true;

    # Create a `docker` alias for podman, to use it as a drop-in replacement
    dockerCompat = true;

    # Required for containers under podman-compose to be able to talk to each other
    defaultNetwork.settings.dns_enabled = true;
  };

  hardware.nvidia-container-toolkit = {
    enable = true;

    extraArgs = [
      "--disable-hook"
      "create-symlinks"
    ];

    package = pkgs.nvidia-container-toolkit.overrideAttrs (old: {
      version = "git";
      src = pkgs.fetchFromGitHub {
        owner = "nvidia";
        repo = "nvidia-container-toolkit";
        rev = "08b3a388e7b1d447e10d4c4d4a71dca29a98a964"; # v1.18.0-rc.2
        hash = "sha256-y81UbNoMfIhl9Rf1H3RTRmGR3pysDtKlApLrIxwou9I=";
      };
      postPatch = ''
        substituteInPlace internal/config/config.go \
          --replace-fail '/usr/bin/nvidia-container-runtime-hook' "$tools/bin/nvidia-container-runtime-hook" \
          --replace-fail '/sbin/ldconfig' '${pkgs.glibc.bin}/sbin/ldconfig'

        # substituteInPlace tools/container/toolkit/toolkit.go \
        #   --replace-fail '/sbin/ldconfig' '${pkgs.glibc.bin}/sbin/ldconfig'

        substituteInPlace cmd/nvidia-cdi-hook/update-ldcache/update-ldcache.go \
          --replace-fail '/sbin/ldconfig' '${pkgs.glibc.bin}/sbin/ldconfig'
      '';
    });
  };

  environment.systemPackages = with pkgs; [
    podman-compose
  ];

  users.users.volandevovan.extraGroups = [ "podman" ];
}

```
