From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: home-manager problem with gtk settings
Date: Thu, 29 Aug 2024 15:35:06 +0000
Message-ID: <338209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338209
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```
  home-manager.users.vo7.gtk.enable = true;
  home-manager.users.vo7.gtk.gtk3.extraConfig.gtk-application-prefer-light-theme = "1";
  home-manager.users.vo7.gtk.gtk4.extraConfig.gtk-application-prefer-light-theme = "1";
```

### Build log

```
[vo7@87a9f8f3b6a231:~] sudo nixos-rebuild switch
building Nix...
building the system configuration...
activating the configuration...
setting up /etc...
reloading user units for vo7...
restarting sysinit-reactivation.target
warning: the following units failed: home-manager-vo7.service

× home-manager-vo7.service - Home Manager environment for vo7
     Loaded: loaded (/etc/systemd/system/home-manager-vo7.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Thu 2024-08-29 17:28:14 CEST; 152ms ago
 Invocation: 12a5ee0af7974c2bb43eeee1e08623fe
    Process: 4003 ExecStart=/nix/store/sjk40sk2njkfaf3ar66sr8kx5qy3imxk-hm-setup-env /nix/store/wickjfjiifaala3hqxd427cg2048hbp4-home-manager-generation (code=exited, status=1/FAILURE)
   Main PID: 4003 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
   Mem peak: 5.8M
        CPU: 171ms

sie 29 17:28:14 87a9f8f3b6a231 hm-activate-vo7[4078]: Please do one of the following:
sie 29 17:28:14 87a9f8f3b6a231 hm-activate-vo7[4078]: - Move or remove the above files and try again.
sie 29 17:28:14 87a9f8f3b6a231 hm-activate-vo7[4078]: - In standalone mode, use 'home-manager switch -b backup' to back up
sie 29 17:28:14 87a9f8f3b6a231 hm-activate-vo7[4078]:   files automatically.
sie 29 17:28:14 87a9f8f3b6a231 hm-activate-vo7[4078]: - When used as a NixOS or nix-darwin module, set
sie 29 17:28:14 87a9f8f3b6a231 hm-activate-vo7[4078]:     'home-manager.backupFileExtension'
sie 29 17:28:14 87a9f8f3b6a231 hm-activate-vo7[4078]:   to, for example, 'backup' and rebuild.
sie 29 17:28:14 87a9f8f3b6a231 systemd[1]: home-manager-vo7.service: Main process exited, code=exited, status=1/FAILURE
sie 29 17:28:14 87a9f8f3b6a231 systemd[1]: home-manager-vo7.service: Failed with result 'exit-code'.
sie 29 17:28:14 87a9f8f3b6a231 systemd[1]: Failed to start Home Manager environment for vo7.
warning: error(s) occurred while switching to the new configuration
[vo7@87a9f8f3b6a231:~] systemctl status home-manager-vo7.service 
× home-manager-vo7.service - Home Manager environment for vo7
     Loaded: loaded (/etc/systemd/system/home-manager-vo7.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Thu 2024-08-29 17:28:14 CEST; 11s ago
 Invocation: 12a5ee0af7974c2bb43eeee1e08623fe
    Process: 4003 ExecStart=/nix/store/sjk40sk2njkfaf3ar66sr8kx5qy3imxk-hm-setup-env /nix/store/wickjfjiifaala3hqxd427cg2048hbp4-home-manager-generation (code=exited, status=1/FAILURE)
   Main PID: 4003 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
   Mem peak: 5.8M
        CPU: 171ms

sie 29 17:28:14 87a9f8f3b6a231 hm-activate-vo7[4078]: Please do one of the following:
sie 29 17:28:14 87a9f8f3b6a231 hm-activate-vo7[4078]: - Move or remove the above files and try again.
sie 29 17:28:14 87a9f8f3b6a231 hm-activate-vo7[4078]: - In standalone mode, use 'home-manager switch -b backup' to back up
sie 29 17:28:14 87a9f8f3b6a231 hm-activate-vo7[4078]:   files automatically.
sie 29 17:28:14 87a9f8f3b6a231 hm-activate-vo7[4078]: - When used as a NixOS or nix-darwin module, set
sie 29 17:28:14 87a9f8f3b6a231 hm-activate-vo7[4078]:     'home-manager.backupFileExtension'
sie 29 17:28:14 87a9f8f3b6a231 hm-activate-vo7[4078]:   to, for example, 'backup' and rebuild.
sie 29 17:28:14 87a9f8f3b6a231 systemd[1]: home-manager-vo7.service: Main process exited, code=exited, status=1/FAILURE
sie 29 17:28:14 87a9f8f3b6a231 systemd[1]: home-manager-vo7.service: Failed with result 'exit-code'.
sie 29 17:28:14 87a9f8f3b6a231 systemd[1]: Failed to start Home Manager environment for vo7.
[vo7@87a9f8f3b6a231:~] systemctl restart home-manager-vo7.service 
Job for home-manager-vo7.service failed because the control process exited with error code.
See "systemctl status home-manager-vo7.service" and "journalctl -xeu home-manager-vo7.service" for details.
[vo7@87a9f8f3b6a231:~] journalctl -xeu home-manager-vo7.service
░░ Subject: A start job for unit home-manager-vo7.service has failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit home-manager-vo7.service has finished with a failure.
░░ 
░░ The job identifier is 4460 and the job result is failed.
sie 29 17:28:33 87a9f8f3b6a231 systemd[1]: Starting Home Manager environment for vo7...
░░ Subject: A start job for unit home-manager-vo7.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit home-manager-vo7.service has begun execution.
░░ 
░░ The job identifier is 4906.
sie 29 17:28:33 87a9f8f3b6a231 hm-activate-vo7[4199]: Starting Home Manager activation
sie 29 17:28:33 87a9f8f3b6a231 hm-activate-vo7[4199]: Activating checkFilesChanged
sie 29 17:28:33 87a9f8f3b6a231 hm-activate-vo7[4199]: Activating checkLinkTargets
**sie 29 17:28:33 87a9f8f3b6a231 hm-activate-vo7[4222]: Existing file '/home/vo7/.config/gtk-4.0/settings.ini' is in the way of '/nix/store/n7940bc89z3nrl5rzdcmny1a54kvq00s-home-manager-files>
sie 29 17:28:34 87a9f8f3b6a231 hm-activate-vo7[4222]: Existing file '/home/vo7/.config/gtk-3.0/settings.ini' is in the way of '/nix/store/n7940bc89z3nrl5rzdcmny1a54kvq00s-home-manager-files>**
sie 29 17:28:34 87a9f8f3b6a231 hm-activate-vo7[4222]: Please do one of the following:
sie 29 17:28:34 87a9f8f3b6a231 hm-activate-vo7[4222]: - Move or remove the above files and try again.
sie 29 17:28:34 87a9f8f3b6a231 hm-activate-vo7[4222]: - In standalone mode, use 'home-manager switch -b backup' to back up
sie 29 17:28:34 87a9f8f3b6a231 hm-activate-vo7[4222]:   files automatically.
sie 29 17:28:34 87a9f8f3b6a231 hm-activate-vo7[4222]: - When used as a NixOS or nix-darwin module, set
sie 29 17:28:34 87a9f8f3b6a231 hm-activate-vo7[4222]:     'home-manager.backupFileExtension'
sie 29 17:28:34 87a9f8f3b6a231 hm-activate-vo7[4222]:   to, for example, 'backup' and rebuild.
sie 29 17:28:34 87a9f8f3b6a231 systemd[1]: home-manager-vo7.service: Main process exited, code=exited, status=1/FAILURE

```


### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
[vo7@87a9f8f3b6a231:~] nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.11 (Vicuna), 24.11pre671089.d0e1602ddde6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338209
