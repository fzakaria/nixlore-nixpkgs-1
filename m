From: "Doosty" <Doosty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Keyd application mapping
Date: Sun, 07 Jan 2024 11:40:53 +0000
Message-ID: <279348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279348
X-GitHub-Login: Doosty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Properly handle the keyd-application-mapper python script and add settings for it.

## Things done

- wrap python script so that it can access `keyd` by name
- add users to group `keyd`, this is mandatory so that the script running in the userspace is allowed to bind
- rename socket to `keyd.socket`, the keyd.sock doesnt exist anymore i guess
- add systemd user service for `keyd-application-mapper`, make sure to keep its environment PATH
- migrate the `keyd-application-mapper` configs from .config to etc, so we dont need home-manager to run it
- add service that changes permissions of `/etc/keyd` so that the script can access them if user is in group `keyd`
- add module settings for the application mapping
- removed the systemd hardening because it somehow didnt let the process set the guid, someone should fix that and readd it

- Built on platform(s)
  - [ x ] x86_64-linux
  - works on my machine (wayland, hyprland)
 
 ### Needs testing
Other maintainers should thoroughly test this and probably make changes, but just throwing this out there because i had it locally for too long and i am irked that the one in nixpkgs doesnt support keyd-application-mapper. This is my first commit please tell me if i did something wrong. Cheers.
@peterhoeg , @JohnAZoidberg , @woojiq

---
GitHub: https://github.com/NixOS/nixpkgs/pull/279348
base-commit: 24fe8bb4f552ad3926274d29e083b79d84707da6
