From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: asusctl: possibly missing dependencies after 6.0.X
Date: Thu, 16 May 2024 23:53:50 +0000
Message-ID: <312319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312319
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
asusctl 6.0.X seems to be missing dependencies

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update 
3. nix-collect-garbage -d
4. reboot
5. try to change anime matrix

### Expected behavior
A clear and concise description of what you expected to happen.

### Additional context

introduced in #309474 #310287

```
Mai 12 19:56:30 9l-zephyr asusd[2916]: INFO:     rog-anime v5.0.10
Mai 12 19:56:31 9l-zephyr asusd[2916]: INFO: Parsed RON for "asusd::ctrl_anime::config::AnimeConfig"
Mai 12 19:56:31 9l-zephyr asusd[2916]: INFO: Device has an AniMe Matrix display: GA402
Mai 14 19:17:08 9l-zephyr asusd[102790]: [INFO  asusd]     rog-anime v6.0.6
Mai 14 19:17:08 9l-zephyr asusd[102790]: [INFO  asusd::ctrl_anime] Anime using the USB interface
Mai 14 19:17:08 9l-zephyr asusd[102790]: [INFO  config_traits] Parsed RON for "asusd::ctrl_anime::config::AnimeConfig"
Mai 14 19:17:08 9l-zephyr asusd[102790]: [INFO  asusd::ctrl_anime] Device has an AniMe Matrix display: GA402
Mai 14 19:17:08 9l-zephyr asusd[102790]: [INFO  asusd] AniMe control: Slash error: No Slash device found
Mai 16 08:16:58 9l-zephyr asusd[2491]: [INFO  asusd]     rog-anime v6.0.6
Mai 16 08:16:58 9l-zephyr asusd[2491]: [INFO  asusd::ctrl_anime] Anime using the USB interface
Mai 16 08:16:58 9l-zephyr asusd[2491]: [INFO  config_traits] Parsed RON for "asusd::ctrl_anime::config::AnimeConfig"
Mai 16 08:16:58 9l-zephyr asusd[2491]: [INFO  asusd::ctrl_anime] Device has an AniMe Matrix display: GA402
Mai 16 08:16:58 9l-zephyr asusd[2491]: [INFO  asusd] AniMe control: Slash error: No Slash device found
# Garbage collected here
Mai 16 16:24:01 9l-zephyr asusd[2545]: [INFO  asusd]     rog-anime v6.0.6
Mai 16 16:24:01 9l-zephyr asusd[2545]: [INFO  asusd::ctrl_anime] Anime using the USB interface
Mai 16 16:24:01 9l-zephyr asusd[2545]: [INFO  config_traits] Parsed RON for "asusd::ctrl_anime::config::AnimeConfig"
Mai 16 16:24:01 9l-zephyr asusd[2545]: [INFO  asusd::ctrl_anime] Device has an AniMe Matrix display: GA402
Mai 16 16:24:01 9l-zephyr asusd[2545]: [INFO  asusd] AniMe control: AniMe Matrix error: Could not open: No such file or directory (os error 2)
Mai 16 16:24:01 9l-zephyr asusd[2545]: [INFO  asusd] AniMe control: Slash error: No Slash device found
```

note 2nd to last line

### Notify maintainers

@K900 @aacebedo 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.0, NixOS, 24.05 (Uakari), 24.05.20240515.33d1e75`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.1`
 - channels(root): `"nixos, nixos-unstable-small, nixpkgs"`
 - nixpkgs: `/nix/store/0qd773b63yg8435w8hpm13zqz7iipcbs-source`
```

(note: flake config)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312319
