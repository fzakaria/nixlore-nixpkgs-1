From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.syncthing-indicator: cannot find syncthing config
Date: Thu, 06 Mar 2025 16:10:02 +0000
Message-ID: <387334.c2704295405@nixpkgs.nixlore.dev>
In-Reply-To: <387334@nixpkgs.nixlore.dev>
References: <387334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387334#issuecomment-2704295405
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On a VM (with GNOME enabled and `environment.systemPackages = with pkgs; [ syncthing gnomeExtensions.syncthing-indicator ];`), I was able to get this extension to work by enabling the syncthing user service.
> 
> Can you try this? I think this extension has some rough edges

I tried `systemd.user.services.syncthing.wantedBy = [ "default.target" ];`, and it barely works. It still fails to start syncthing, notifying "daemon-error" periodically, until I manually do `systemctl --user stop syncthing` and then `systemctl --user start syncthing`. Here's the journal of a failing attempt to start syncthing:

```
Mar 06 23:55:54 absolute systemd[3345]: Started Syncthing - Open Source Continuous File Synchronization.
Mar 06 23:55:54 absolute syncthing[4070]: [start] INFO: syncthing v1.29.2 "Gold Grasshopper" (go1.23.6 linux-amd64) nix@nix 1980-01-01 00:00:00 UTC [noupgrade]
Mar 06 23:55:54 absolute syncthing[4070]: [O72KC] INFO: My ID: O72KCXL-XJZSVPS-7547GYH-6SS3VOF-AWY3Y22-EKBYFYP-OOD6RLR-OSO76AY
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Hashing performance is 775.07 MB/s
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Overall send rate is unlimited, receive rate is unlimited
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Using discovery mechanism: IPv4 local broadcast discovery on port 21027
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Using discovery mechanism: IPv6 local multicast discovery on address [ff12::8384]:21027
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Listen (BEP/tcp): listen tcp 0.0.0.0:22000: bind: address already in use
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: listenerSupervisor@tcp://0.0.0.0:22000: service tcp://0.0.0.0:22000 failed: listen tcp 0.0.0.0:22000: bind: address already in use
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Listen (BEP/tcp): listen tcp 0.0.0.0:22000: bind: address already in use
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: listenerSupervisor@tcp://0.0.0.0:22000: service tcp://0.0.0.0:22000 failed: listen tcp 0.0.0.0:22000: bind: address already in use
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Listen (BEP/tcp): listen tcp 0.0.0.0:22000: bind: address already in use
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: listenerSupervisor@tcp://0.0.0.0:22000: service tcp://0.0.0.0:22000 failed: listen tcp 0.0.0.0:22000: bind: address already in use
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Listen (BEP/quic): listen udp 0.0.0.0:22000: bind: address already in use
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: listenerSupervisor@quic://0.0.0.0:22000: service quic://0.0.0.0:22000 failed: listen udp 0.0.0.0:22000: bind: address already in use
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Listen (BEP/quic): listen udp 0.0.0.0:22000: bind: address already in use
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: listenerSupervisor@quic://0.0.0.0:22000: service quic://0.0.0.0:22000 failed: listen udp 0.0.0.0:22000: bind: address already in use
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Listen (BEP/quic): listen udp 0.0.0.0:22000: bind: address already in use
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: listenerSupervisor@quic://0.0.0.0:22000: service quic://0.0.0.0:22000 failed: listen udp 0.0.0.0:22000: bind: address already in use
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Ready to synchronize DCIM (sendreceive)
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] WARNING: Failed starting API: listen tcp 127.0.0.1:8384: bind: address already in use
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Failed initial scan of sendreceive folder DCIM
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] WARNING: Starting API/GUI: listen tcp 127.0.0.1:8384: bind: address already in use
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Ready to synchronize Documents (sendreceive)
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Ready to synchronize KernelFlasher (sendreceive)
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Ready to synchronize Music (sendreceive)
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Ready to synchronize Pictures (sendreceive)
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Ready to synchronize "C:\\ProgramData\\PopCap Games" (PopCap Games) (sendreceive)
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Ready to synchronize Private (sendreceive)
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Ready to synchronize Public (sendreceive)
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Ready to synchronize Videos (sendreceive)
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Ready to synchronize apk (sendreceive)
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Ready to synchronize "Server Config" (default) (sendreceive)
Mar 06 23:55:55 absolute syncthing[4070]: [O72KC] INFO: Exiting
Mar 06 23:55:55 absolute systemd[3345]: syncthing.service: Main process exited, code=exited, status=1/FAILURE
Mar 06 23:55:55 absolute systemd[3345]: syncthing.service: Failed with result 'exit-code'.
```
