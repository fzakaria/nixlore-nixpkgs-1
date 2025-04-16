From: "nikololiahim" <nikololiahim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multiple packages: crash on aarch64-linux
Date: Wed, 16 Apr 2025 09:54:33 +0000
Message-ID: <399133.c2809042637@nixpkgs.nixlore.dev>
In-Reply-To: <399133@nixpkgs.nixlore.dev>
References: <399133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399133#issuecomment-2809042637
X-GitHub-Login: nikololiahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly enough, I tried installing the qbittorrent-nox package both from master and  nixos-24.11 branches, and the error is slightly different:

Attempting to install qbittorrent-nox from the latest stable branch nixos-24.11:
```
× qbittorrent.service - qBittorrent-nox service
     Loaded: loaded (/etc/systemd/system/qbittorrent.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Wed 2025-04-16 09:49:22 UTC; 2min 1s ago
   Duration: 68ms
 Invocation: e444da28ffd94d66b81cfcb8cbda8464
       Docs: man:qbittorrent-nox(1)
    Process: 77621 ExecStartPre=/nix/store/4qq3n5ry09amg43j0r2v2spn2iqp2xj5-qbittorrent-run-prestart (code=exited, status=0/SUCCESS)
    Process: 77627 ExecStart=/nix/store/f438d74v2hf320psv9mkimw96da2dh1w-qbittorrent-nox-5.0.1/bin/qbittorrent-nox (code=exited, status=203/EXEC)
   Main PID: 77627 (code=exited, status=203/EXEC)
         IP: 0B in, 0B out
         IO: 16K read, 0B written
        CPU: 54ms

Apr 16 09:49:21 rpi4b systemd[1]: Starting qBittorrent-nox service...
Apr 16 09:49:22 rpi4b systemd[1]: Started qBittorrent-nox service.
Apr 16 09:49:22 rpi4b (rent-nox)[77627]: qbittorrent.service: Failed to execute /nix/store/f438d74v2hf320psv9mkimw96da2dh1w-qbittorrent-nox-5.0.1/bin/qbittorrent-nox: Exec format error
Apr 16 09:49:22 rpi4b (rent-nox)[77627]: qbittorrent.service: Failed at step EXEC spawning /nix/store/f438d74v2hf320psv9mkimw96da2dh1w-qbittorrent-nox-5.0.1/bin/qbittorrent-nox: Exec format error
Apr 16 09:49:22 rpi4b systemd[1]: qbittorrent.service: Main process exited, code=exited, status=203/EXEC
Apr 16 09:49:22 rpi4b systemd[1]: qbittorrent.service: Failed with result 'exit-code'.
```
