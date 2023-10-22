From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild with --target-host hangs in github action environment
Date: Sun, 22 Oct 2023 07:20:20 +0000
Message-ID: <262686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262686
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've set up a github action to deploy nixos on remote hosts with command
```
nix run nixpkgs#nixos-rebuild -- --flake .#"$host" --target-host deploy@"$host".rvf6.com --use-remote-sudo switch
```
But after #258571, it stops working.

The failed job https://github.com/duament/flakes/actions/runs/6598694622/job/17926924711 shows it hangs for about 2 hours and exit abnormally. On the target host I found `nixos-rebuild-switch-to-configuration.service` exited successfully but the `systemd-run` process hangs.

I can also reproduce it locally with `systemd-run --user --same-dir nix run nixpkgs#nixos-rebuild -- --flake .#az --target-host deploy@az.rvf6.com --use-remote-sudo switch`.

Might be related to tty.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run nixos-rebuild --target-host either in github action environment or locally with systemd-run

### Expected behavior
Exit successfully

### Screenshots
```
❯ systemctl status nixos-rebuild-switch-to-configuration.service session-16.scope
○ nixos-rebuild-switch-to-configuration.service - /nix/store/hy54mnahnssgf95wfk890gr6kgamnizq-nixos-system-az-23.11.20231021.fcb40e7/bin/switch-to-configuration switch
     Loaded: loaded (/run/systemd/transient/nixos-rebuild-switch-to-configuration.service; transient)
  Transient: yes
     Active: inactive (dead) since Sun 2023-10-22 14:45:28 HKT; 26min ago
   Duration: 4.190s
    Process: 5365 ExecStart=/nix/store/hy54mnahnssgf95wfk890gr6kgamnizq-nixos-system-az-23.11.20231021.fcb40e7/bin/switch-to-configuration switch (code=exited, status=0/SUCCESS)
   Main PID: 5365 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
        CPU: 1.147s

Oct 22 14:45:25 az nixos[5365]: switching to system configuration /nix/store/hy54mnahnssgf95wfk890gr6kgamnizq-nixos-system-az-23.11.20231021.fcb40e7
Oct 22 14:45:26 az su[5616]: Successful su for deploy by root
Oct 22 14:45:26 az su[5616]: pam_unix(su:session): session opened for user deploy(uid=993) by (uid=0)
Oct 22 14:45:26 az su[5616]: pam_unix(su:session): session closed for user deploy
Oct 22 14:45:26 az su[5623]: Successful su for rvfg by root
Oct 22 14:45:26 az su[5623]: pam_unix(su:session): session opened for user rvfg(uid=1000) by (uid=0)
Oct 22 14:45:27 az su[5623]: pam_unix(su:session): session closed for user rvfg
Oct 22 14:45:28 az nixos[5365]: finished switching to system configuration /nix/store/hy54mnahnssgf95wfk890gr6kgamnizq-nixos-system-az-23.11.20231021.fcb40e7
Oct 22 14:45:28 az systemd[1]: nixos-rebuild-switch-to-configuration.service: Deactivated successfully.
Oct 22 14:45:28 az systemd[1]: nixos-rebuild-switch-to-configuration.service: Consumed 1.147s CPU time, no IO, no IP traffic.

● session-16.scope - Session 16 of User deploy
     Loaded: loaded (/run/systemd/transient/session-16.scope; transient)
  Transient: yes
     Active: active (running) since Sun 2023-10-22 14:45:22 HKT; 26min ago
         IP: 0B in, 0B out
         IO: 228.0K read, 3.8M written
      Tasks: 5
     Memory: 704.0K
        CPU: 378ms
     CGroup: /user.slice/user-993.slice/session-16.scope
             ├─5305 "sshd: deploy [priv]"
             ├─5319 "sshd: deploy@notty"
             ├─5355 fish -c "sudo --preserve-env=NIXOS_INSTALL_BOOTLOADER -- systemd-run -E LOCALE_ARCHIVE --collect --no-ask-password --pty --quiet --same-dir --service-type=exec --unit=nixos-re>
             ├─5363 sudo --preserve-env=NIXOS_INSTALL_BOOTLOADER -- systemd-run -E LOCALE_ARCHIVE --collect --no-ask-password --pty --quiet --same-dir --service-type=exec --unit=nixos-rebuild-swi>
             └─5364 systemd-run -E LOCALE_ARCHIVE --collect --no-ask-password --pty --quiet --same-dir --service-type=exec --unit=nixos-rebuild-switch-to-configuration --wait /nix/store/hy54mnahn>

Oct 22 14:45:22 az systemd[1]: Started Session 16 of User deploy.
Oct 22 14:45:23 az sudo[5340]:   deploy : PWD=/var/empty ; USER=root ; COMMAND=/run/current-system/sw/bin/nix-env -p /nix/var/nix/profiles/system --set /nix/store/hy54mnahnssgf95wfk890gr6kgamnizq>
Oct 22 14:45:23 az sudo[5340]: pam_unix(sudo:session): session opened for user root(uid=0) by (uid=993)
Oct 22 14:45:23 az sudo[5340]: pam_unix(sudo:session): session closed for user root
Oct 22 14:45:24 az sudo[5351]:   deploy : PWD=/var/empty ; USER=root ; COMMAND=/run/current-system/sw/bin/systemd-run -E LOCALE_ARCHIVE --collect --no-ask-password --pty --quiet --same-dir --serv>
Oct 22 14:45:24 az sudo[5351]: pam_unix(sudo:session): session opened for user root(uid=0) by (uid=993)
Oct 22 14:45:24 az sudo[5351]: pam_unix(sudo:session): session closed for user root
Oct 22 14:45:24 az sudo[5363]:   deploy : PWD=/var/empty ; USER=root ; COMMAND=/run/current-system/sw/bin/systemd-run -E LOCALE_ARCHIVE --collect --no-ask-password --pty --quiet --same-dir --serv>
Oct 22 14:45:24 az sudo[5363]: pam_unix(sudo:session): session opened for user root(uid=0) by (uid=993)
```
### Additional context

### Notify maintainers

@thiagokokada

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.11 (Tapir), 23.11.20231021.fcb40e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/store/xvwsw3qcgzw1xs4i9yypl9qipq08maig-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262686
