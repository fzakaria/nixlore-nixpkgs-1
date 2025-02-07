From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: add support for --private-users
Date: Fri, 07 Feb 2025 15:45:06 +0000
Message-ID: <362210.c2643286340@nixpkgs.nixlore.dev>
In-Reply-To: <362210@nixpkgs.nixlore.dev>
References: <362210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362210#issuecomment-2643286340
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seam to be working properly when using network namespaces (see https://github.com/NixOS/nixpkgs/pull/359352), `privateUsers = "pick";` results in:
```
systemd-nspawn[170907]: Container webserver has been shut down.
systemd-nspawn[170907]: Cannot remove '/run/nixos-containers/.#machine.webserver80263bc4858d1fe4', ignoring: Operation not permitted
systemd[1]: container@webserver.service: Deactivated successfully.
systemd[1]: Stopped Container 'webserver'.
systemd[1]: container@webserver.service: Consumed 2.636s CPU time, 43.9M memory peak.
systemd[1]: Starting Container 'webserver'...
systemd-nspawn[172144]: ░ Spawning container webserver on /run/nixos-containers/.#machine.webserver4ea14c03a4f25bfb.
systemd-nspawn[172163]: Selected user namespace base 1273430016 and range 65536.
systemd-nspawn[172173]: Failed to join network namespace: Operation not permitted
systemd-nspawn[172144]: Child died too early.
systemd[1]: container@webserver.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: container@webserver.service: Failed with result 'exit-code'.
systemd[1]: Failed to start Container 'webserver'.
systemd[1]: container@webserver.service: Scheduled restart job, restart counter is at 1.
```
