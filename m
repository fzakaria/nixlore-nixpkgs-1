From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-containers: fix enableTun option
Date: Tue, 19 Nov 2024 13:55:29 +0000
Message-ID: <357276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357276
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After upgrading to `24.11`, my container failed to start:

```
Nov 19 14:29:18 nixos-oci systemd[1]: Starting Container 'web'...
Nov 19 14:29:18 nixos-oci systemd-nspawn[159842]: ░ Spawning container web on /var/lib/nixos-containers/web.
Nov 19 14:29:18 nixos-oci systemd-nspawn[159852]: Selected user namespace base 76480512 and range 65536.
Nov 19 14:29:18 nixos-oci systemd-nspawn[159852]: mknod(/var/lib/nixos-containers/web/dev/net/tun) failed: Operation not permitted
Nov 19 14:29:18 nixos-oci systemd[1]: run-systemd-nspawn-unix\x2dexport-web.mount: Deactivated successfully.
Nov 19 14:29:18 nixos-oci systemd[1]: container@web.service: Main process exited, code=exited, status=1/FAILURE
Nov 19 14:29:18 nixos-oci systemd[1]: container@web.service: Failed with result 'exit-code'.
Nov 19 14:29:18 nixos-oci systemd[1]: Failed to start Container 'web'.
Nov 19 14:29:18 nixos-oci systemd[1]: container@web.service: Scheduled restart job, restart counter is at 5.
Nov 19 14:29:18 nixos-oci systemd[1]: container@web.service: Start request repeated too quickly.
Nov 19 14:29:18 nixos-oci systemd[1]: container@web.service: Failed with result 'exit-code'.
Nov 19 14:29:18 nixos-oci systemd[1]: Failed to start Container 'web'.
```

I found this other helpful comment on discourse: https://discourse.nixos.org/t/error-cannot-open-tun-tap-dev-dev-net-tun-inside-systemd-nspawn-container/18079/4?u=paulgrandperrin and it works.

Looking a title bit into it, it makes sense to me: when using private users, `mknod /dev/net/tun` is run from the guest and therefor needs the `m` modifier.

Recent contributors: @r-vdp  @K900 @Sohalt @Gabriella439 @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/357276
base-commit: bb6e579b1acb03404f0b4243946f97bfd2e7372c
