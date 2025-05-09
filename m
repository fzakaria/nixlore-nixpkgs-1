From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.oci-containers.containers: podman rootless not working
Date: Fri, 09 May 2025 20:46:10 +0000
Message-ID: <389088.c2867842576@nixpkgs.nixlore.dev>
In-Reply-To: <389088@nixpkgs.nixlore.dev>
References: <389088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389088#issuecomment-2867842576
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Looking at this podman discussion](https://github.com/containers/podman/discussions/20573), trying to set `User=` in a systemd service to run rootless podman has problems.
Later in the thread, some kinds of "magic combinations" that could resolve the problem have been found, but those are not well documented and may not work in all cases.
Another suggested solution is to create a *user* service (instead of a system service).

Personally, for running rootless podman containers on NixOS, I used the home-manager options [that were introduced with this PR](https://github.com/nix-community/home-manager/pull/4801), and the container was running quite easily.
The home-manager module is based on quadlets running as user services, so this should be more robust than the "magic combinations" proposed before.

Below is what I did to run a rootless podman container using home-manager:
```nix
{
  # Needed or else the service fails saying "cannot open connection to remote store 'daemon'"
  nix.settings.allowed-users = [ cfg.user ];

  home-manager.users.${cfg.user} = {
    home.stateVersion = "24.11";

    services.podman = {
      enable = true;
      enableTypeChecks = true; # Probably not required but seems better to enable

      containers.wallos = {
        image = "bellamy/wallos:${cfg.version}";

        volumes = [
          "${cfg.stateDir}/db:/var/www/html/db"
          "${cfg.stateDir}/logos:/var/www/html/images/uploads/logos"
        ];

        ports = [
          "127.0.0.1:8080:80/tcp"
        ];
      };
    };
  };
}
```

Of course, it would be better if we could fix the rootless podman use-case with the NixOS options, but the home-manager solution can be used in the meantime.
