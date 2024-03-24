From: "Castone22" <Castone22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: FlareSolverr
Date: Sun, 24 Mar 2024 14:05:31 +0000
Message-ID: <294789.c2016820757@nixpkgs.nixlore.dev>
In-Reply-To: <294789@nixpkgs.nixlore.dev>
References: <294789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294789#issuecomment-2016820757
X-GitHub-Login: Castone22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

provided you're willing to do a work around you can use oci with podman to run it by doing something like
```nix
{ lib, config, pkgs, ... }: 
{
  virtualisation = {
    podman = {
      enable = true;

      # Create a `docker` alias for podman, to use it as a drop-in replacement
      dockerCompat = true;

      # Required for containers under podman-compose to be able to talk to each other.
      defaultNetwork.settings.dns_enabled = true;
    };

    oci-containers = {
      backend = "podman";
      containers = {
        flare-solvarr = {
          image = "ghcr.io/flaresolverr/flaresolverr:latest";
          autoStart = true;
          ports = ["127.0.0.1:8191:8191"];
          environment = {
            LOG_LEVEL = "info";
            LOG_HTML = "false";
            CAPTCHA_SOLVER = "hcaptcha-solver";
            TZ="America/New_York";
          };
        };
      };
    };


    
  };
}
```
