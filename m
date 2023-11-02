From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rsync segfaults with `*** buffer overflow detected ***: terminated `
Date: Thu, 02 Nov 2023 13:03:44 +0000
Message-ID: <265014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265014
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm running on nixos-unstable and rsync segfaults with the error below. I tried the same rsync version on archlinux and it seems to work fine there, so the error is nixpkgs-specific.
```
 rsync --verbose \
-e ssh\ -l\ root\ -T \
-FD \
--checksum \
--times \
--perms \
--recursive \
--links \
--delete-excluded \
--mkpath  . .
sending incremental file list
*** buffer overflow detected ***: terminated
rsync: connection unexpectedly closed (0 bytes received so far) [Receiver]
rsync error: error in rsync protocol data stream (code 12) at io.c(231) [Receiver=3.2.7]
zsh: abort (core dumped)  noglob rsync --verbose -e ssh\ -l\ root\ -T -FD --checksum --times --perms
```
The rsync above being run has the hash ` /nix/store/i9dgn6ymv732q5gzw669y6y9zxsv3x2z-rsync-3.2.7/bin/rsync`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run the command above in any directory.
2. Observe output

### Expected behavior
The command succeeds as it did before on nixos and still does on other OS's

### Screenshots
If applicable, add screenshots to help explain your problem.
Here is a screenshot of the output on arch for comparison
![image](https://github.com/NixOS/nixpkgs/assets/1719781/8f901302-6cbc-4ab8-b322-2a1df04bac5b)

### Additional context
Add any other context about the problem here.

### Notify maintainers

@ehmry @kampfschlaefer @ivan

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.11 (Tapir), 23.11.20231029.0cbe9f6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `""`
 - channels(pinpox): `"home-manager"`
 - nixpkgs: `/nix/store/35dcag44a0ymww0vy0s4jjgxwpv9g62d-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265014
