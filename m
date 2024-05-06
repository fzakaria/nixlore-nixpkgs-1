From: "mmalter" <mmalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gitea service would not boot because of a missing certificate.
Date: Mon, 06 May 2024 05:25:49 +0000
Message-ID: <309461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309461
X-GitHub-Login: mmalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
journalctl | grep gitea
mai 06 07:16:25 menuiserie gitea[1217]: 2024/05/06 07:16:25 routers/init.go:60:mustInit() [F] code.gitea.io/gitea/services/auth/source/oauth2.Init failed: Error while loading or creating JWT key: no valid PEM data found in /var/lib/gitea/data/jwt/private.pem
mai 06 07:16:25 menuiserie systemd[1]: gitea.service: Main process exited, code=exited, status=1/FAILURE
mai 06 07:16:25 menuiserie systemd[1]: gitea.service: Failed with result 'exit-code'.
mai 06 07:16:26 menuiserie systemd[1]: gitea.service: Scheduled restart job, restart counter is at 6.
mai 06 07:16:26 menuiserie systemd[1]: gitea.service: Start request repeated too quickly.
mai 06 07:16:26 menuiserie systemd[1]: gitea.service: Failed with result 'exit-code'.
mai 06 07:16:26 menuiserie systemd[1]: Failed to start gitea.
```

### Steps To Reproduce
Enabled the gitea service from nixpkgs, built a vm, booted the vm, ssh into the vm, check the service status.

### Expected behavior
gitea.service should boot up with the default options.

### Notify maintainers
@srhb @ma27 @pyrox0 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.84, NixOS, 23.11 (Tapir), 23.11.5987.d272ca50d1f7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, release-23.11.tar.gz-23.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309461
