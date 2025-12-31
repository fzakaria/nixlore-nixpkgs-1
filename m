From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: failed to restart sysinit-reactivation.target
Date: Wed, 31 Dec 2025 16:01:17 +0000
Message-ID: <378535.c3702438110@nixpkgs.nixlore.dev>
In-Reply-To: <378535@nixpkgs.nixlore.dev>
References: <378535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378535#issuecomment-3702438110
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am once again having this same issue, seems like 10 seconds is not enough anymore.
Perhaps there is a bug somewhere and increasing the timeout is not the proper fix?

The symptoms I'm having match what I described last time:

```
Dec 31 04:07:37 hera nixos-upgrade-start[196752]: [agenix] symlinking new secrets to /run/agenix (generation 4)...
Dec 31 04:07:37 hera nixos-upgrade-start[196752]: [agenix] removing old secrets (generation 3)...
Dec 31 04:07:37 hera nixos-upgrade-start[196752]: [agenix] chowning...
Dec 31 04:07:38 hera nixos-upgrade-start[196752]: setting up /etc...
Dec 31 04:07:48 hera nixos-upgrade-start[196711]: restarting sysinit-reactivation.target
Dec 31 04:07:58 hera nixos-upgrade-start[196711]: Failed to restart sysinit-reactivation.target: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
Dec 31 04:07:59 hera nixos-upgrade-start[196711]: reloading the following units: phpfpm-nextcloud.service
Dec 31 04:08:03 hera nixos[196711]: switching to system configuration /nix/store/lxz3b06gk5r7mmji8s6dwza1npdg0jm3-nixos-system-hera-25.11.20251226.f560cce failed (status 4)
Dec 31 04:08:03 hera systemd[1]: nixos-rebuild-switch-to-configuration.service: Main process exited, code=exited, status=4/NOPERMISSION
```

```
Dec 30 13:23:41 hera systemd[1]: Reached target Reactivate sysinit units.
Dec 31 04:07:59 hera systemd[1]: Stopped target Reactivate sysinit units.
Dec 31 04:07:59 hera systemd[1]: Stopping Reactivate sysinit units...
Dec 31 04:07:59 hera systemd[1]: Reached target Reactivate sysinit units.
Dec 31 14:38:32 hera systemd[1]: Stopped target Reactivate sysinit units.
```
