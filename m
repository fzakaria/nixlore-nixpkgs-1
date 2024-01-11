From: "SebastianStork" <SebastianStork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.wireless.environmentFile doesn't accept complicated paths
Date: Thu, 11 Jan 2024 21:41:43 +0000
Message-ID: <280360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280360
X-GitHub-Login: SebastianStork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The [option](https://search.nixos.org/options?channel=23.11&show=networking.wireless.environmentFile&from=0&size=50&sort=relevance&type=packages&query=wireless.envir) "networking.wireless.environmentFile" doesn't accept paths with more than one "/". 

### Steps To Reproduce
Assign `./wireless.env` or `../wireless.env` to environmentFile (with the files in the correct locations ofc) and rebuild nixos. The rebuild is successful and the environment variables work correctly.
Assign `./secrets/wireless.env` or `../../wireless.env` to the attribute (from my config: `environmentFile = ../secrets/wireless.env;`) and rebuild . The rebuild causes a bunch of errors, among them `wpa_supplicant.service: Failed to load environment files: No such file or directory`.

### Expected behavior
The attribute should accept any kind of value with the data type path.

### Error Message
```console
restarting the following units: wpa_supplicant.service
Job for wpa_supplicant.service failed because of unavailable resources or another system error.
See "systemctl status wpa_supplicant.service" and "journalctl -xeu wpa_supplicant.service" for details.
warning: the following units failed: wpa_supplicant.service

× wpa_supplicant.service - WPA Supplicant instance
     Loaded: loaded (/etc/systemd/system/wpa_supplicant.service; enabled; preset: enabled)
     Active: failed (Result: resources) since Thu 2024-01-11 22:07:29 CET; 257ms ago
   Duration: 6min 19.172s
         IP: 0B in, 0B out
        CPU: 0

Jan 11 22:07:29 dell-laptop systemd[1]: wpa_supplicant.service: Deactivated successfully.
Jan 11 22:07:29 dell-laptop systemd[1]: Stopped WPA Supplicant instance.
Jan 11 22:07:29 dell-laptop systemd[1]: wpa_supplicant.service: Failed to load environment files: No such file or directory
Jan 11 22:07:29 dell-laptop systemd[1]: wpa_supplicant.service: Failed to run 'start' task: No such file or directory
Jan 11 22:07:29 dell-laptop systemd[1]: wpa_supplicant.service: Failed with result 'resources'.
Jan 11 22:07:29 dell-laptop systemd[1]: Failed to start WPA Supplicant instance.
Jan 11 22:07:29 dell-laptop systemd[1]: wpa_supplicant.service: Failed to load environment files: No such file or directory
Jan 11 22:07:29 dell-laptop systemd[1]: wpa_supplicant.service: Failed to run 'start' task: No such file or directory
Jan 11 22:07:29 dell-laptop systemd[1]: wpa_supplicant.service: Failed with result 'resources'.
Jan 11 22:07:29 dell-laptop systemd[1]: Failed to start WPA Supplicant instance.
warning: error(s) occurred while switching to the new configuration
```

### Side Note
I also noticed, that the [documentation](https://search.nixos.org/options?channel=23.11&show=networking.wireless.environmentFile&from=0&size=50&sort=relevance&type=packages&query=wireless.envir) falsely says the path should be in quotes: `networking.wireless.environmentFile = "/run/secrets/wireless.env";`. At least I'm not doing that.

### Notify maintainers
@rnhmjoj 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.71, NixOS, 23.11 (Tapir), 23.11.20240110.3dc440f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280360
