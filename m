From: "MerkuR-92" <MerkuR-92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Mon, 21 Apr 2025 11:08:39 +0000
Message-ID: <374771.c2818194788@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2818194788
X-GitHub-Login: MerkuR-92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update: [ilya-zlobintsev/LACT#547](https://github.com/ilya-zlobintsev/LACT/issues/547) flatpak for LACT on NixOS has issues.

I'm the one who opened that issue. 

Given how important LACT is as a piece of software for NixOS, and the major (and frequent) changes/bug fixes happening from version to version, I thought it was relevant to find a way to get the Flatpak version working—especially since it's officially maintained and kept up to date by the developer.

Maybe this isn't the right place to bring it up, and it might go against the efforts being made to maintain the package, but I believe that finding a way to fully load the service (with the daemon and its missing components) using the Flatpak as a base could potentially be a better solution.

With this, I've managed to successfully load the daemon:

```
 # LACT Control Daemon (Flatpak)
  systemd.services.lactd = {
    description = "LACT Control Daemon (via Flatpak)";
    after = [ "multi-user.target" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Environment = [
        "FLATPAK_INSTALL_USER=rene"
        "VULKANINFO_COMMAND=${pkgs.flatpak}/bin/flatpak run --filesystem=/tmp --command=vulkaninfo io.github.ilya_zlobintsev.LACT"
      ];
      ExecStart = ''
        ${pkgs.runtimeShell} -c 'eval $(${pkgs.flatpak}/bin/flatpak run --command=lact io.github.ilya_zlobintsev.LACT flatpak generate-daemon-cmd)'
      '';
      Nice = "-10";
      Restart = "on-failure";
    };
  };
```

But as an Nvidia user, there are at least two other components that can't be read/loaded: the PCI ID database and the Nvidia Management Library:

```
[rene@nixos:~]$ systemctl status lactd.service
● lactd.service - LACT Control Daemon (via Flatpak)
     Loaded: loaded (/etc/systemd/system/lactd.service; enabled; preset: ignored)
     Active: active (running) since Fri 2025-04-18 22:52:28 CST; 6h ago
 Invocation: 7e6a8a6318fd447bb030640da3ad1898
   Main PID: 1329 (bash)
         IP: 0B in, 0B out
         IO: 54.3M read, 20K written
      Tasks: 4 (limit: 115449)
     Memory: 61.9M (peak: 64.8M)
        CPU: 193ms
     CGroup: /system.slice/lactd.service
             ├─1329 /nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash -c "eval \$(/nix/store/70ygh183hwz6n7kk1inrj3hlixz6yxnr-flatpak-1.16.0/bin/flatpak run --command=lact io.github.ilya_zlobintsev.LACT flatpak generate-daemon-cmd)"
             └─1358 /var/lib/flatpak/runtime/org.gnome.Platform/x86_64/48/bcc39a760692dffe68b8286a68fb88bf3426862d48e6b11e84b50fd96ac9ea1a/files/lib/x86_64-linux-gnu/ld-linux-x86-64.so.2 --library-path /var/lib/flatpak/app/io.github.ilya_zlobintsev.LACT/x86_64/stable/4f89c17b2>

abr 18 22:52:29 nixos bash[1358]: 2025-04-19T04:52:29.054741Z  INFO lact_daemon: service started too early, waiting 8.4 seconds
abr 18 22:52:37 nixos bash[1358]: 2025-04-19T04:52:37.472622Z  INFO lact_daemon::socket: listening on "/run/lactd.sock"
abr 18 22:52:37 nixos bash[1358]: 2025-04-19T04:52:37.472649Z  INFO lact_daemon::server: TCP listener disabled
abr 18 22:52:37 nixos bash[1358]: 2025-04-19T04:52:37.472761Z  WARN lact_daemon::server::handler: could not read PCI ID database: file not found, device information will be limited
abr 18 22:52:37 nixos bash[1358]: 2025-04-19T04:52:37.474038Z ERROR lact_daemon::server::handler: could not load Nvidia management library: a libloading error occurred: libnvidia-ml.so.1: cannot open shared object file: No such file or directory
abr 18 22:52:37 nixos bash[1358]: 2025-04-19T04:52:37.474062Z ERROR lact_daemon::server::gpu_controller: NVML is missing, Nvidia controls will not be available
abr 18 22:52:37 nixos bash[1358]: 2025-04-19T04:52:37.474131Z  INFO lact_daemon::server::handler: initialized nvidia controller for GPU 10DE:2684-1462:5103-0000:01:00.0 at '/sys/class/drm/card1/device'
abr 18 22:52:37 nixos bash[1358]: 2025-04-19T04:52:37.475046Z  INFO lact_daemon::server::handler: initialized 1 GPUs
abr 19 04:55:17 nixos bash[1358]: 2025-04-19T10:55:17.056660Z  WARN lact_daemon::server::gpu_controller::amd: could not load vulkan info: Exit code exit status: 1 for 'vulkaninfo':  error: Opción desconocida --summary
```

And at that point, I’m not sure how to proceed.
