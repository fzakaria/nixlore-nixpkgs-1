From: "jjpe" <jjpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam crashes when opened
Date: Tue, 19 Dec 2023 11:11:10 +0000
Message-ID: <275384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275384
X-GitHub-Login: jjpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Steam application crashes when opened

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Steam
2. execute `steam` e.g. from Bash

### Expected behavior
I expected steam to open.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.
```
[j@lear:~]$ steam
steam.sh[8697]: Running Steam on nixos 24.05 64-bit
steam.sh[8697]: STEAM_RUNTIME is enabled automatically
setup.sh[8777]: Steam runtime environment up-to-date!
steam.sh[8697]: Steam client's requirements are satisfied
[2023-12-19 12:01:41] Startup - updater built Dec  8 2023 00:32:59
[2023-12-19 12:01:41] Startup - Steam Client launched with: '/home/j/.local/share/Steam/ubuntu12_32/steam'
12/19 12:01:41 Init: Installing breakpad exception handler for appid(steam)/version(1702079146)/tid(8813)
Authorization required, but no authorization protocol specified

src/steamexe/updateui_xwin.cpp (339) : Could not open connection to X
src/steamexe/updateui_xwin.cpp (339) : Could not open connection to X
12/19 12:01:41 Init: Installing breakpad exception handler for appid(steam)/version(1702079146)/tid(8813)
/usr/bin/zenity: /home/j/.local/share/Steam/ubuntu12_32/steam-runtime/lib/x86_64-linux-gnu/libselinux.so.1: no version information available (required by /lib64/libgio-2.0.so.0)
/usr/bin/zenity: /home/j/.local/share/Steam/ubuntu12_32/steam-runtime/usr/lib/x86_64-linux-gnu/libxml2.so.2: version `LIBXML2_2.9.0' not found (required by /nix/store/x1swpwd1izrwbk1ksjg03zmpk6y8dj1h-appstream-0.15.5/lib/libappstream.so.4)
src/steamexe/main.cpp (1223) : failed to initialize update status ui, or create initial window
src/steamexe/main.cpp (1223) : failed to initialize update status ui, or create initial window
assert_20231219120141_4.dmp[8818]: Uploading dump (out-of-process)
/tmp/dumps/assert_20231219120141_4.dmp

[j@lear:~]$ assert_20231219120141_4.dmp[8818]: Finished uploading minidump (out-of-process): success = yes
assert_20231219120141_4.dmp[8818]: response: CrashID=bp-5733e3f7-da23-4623-876f-0e6272231219
assert_20231219120141_4.dmp[8818]: file ''/tmp/dumps/assert_20231219120141_4.dmp'', upload yes: ''CrashID=bp-5733e3f7-da23-4623-876f-0e6272231219''
```
### Notify maintainers

@jagajaga
@jonringer
@bobby285271

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
[j@lear:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 24.05 (Uakari), 24.05pre560622.91a00709aebb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(j): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

I'm using the `nixos-unstable` channel.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275384
