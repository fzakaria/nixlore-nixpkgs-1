From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immersed-vr from unstable fails to run
Date: Sun, 10 Dec 2023 21:34:11 +0000
Message-ID: <267408.c1849091966@nixpkgs.nixlore.dev>
In-Reply-To: <267408@nixpkgs.nixlore.dev>
References: <267408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267408#issuecomment-1849091966
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these and a few additional configurations where neede on my system to make it work :)
`
  hardware.opengl = {
    enable = true;
    driSupport = true;
    driSupport32Bit = true;
    extraPackages = with pkgs; [
      libva
      vaapiVdpau
      libvdpau-va-gl
    ];
  };
  networking.firewall.allowedTCPPorts = [
    21000
    21013
    ];
`
after that it worked :)
