From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire-pulse.service does not activate from its socket
Date: Sat, 12 Oct 2024 21:50:17 +0000
Message-ID: <348155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348155
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Ran into this issue trying to use `quickemu`, and getting
> qemu-system-x86_64: could not stat pidfile /run/user/1000/pulse/pid: No such file or directory

Checking `systemctl status` shows that the socket is active but apparently is not recieving a trigger to start the service?

Rolling back my config to nixpkgs rev 1355a0cbfeac61d785b7183c0caaec1f97361b43 and it works. Current config nixpkgs rev bc947f541ae55e999ffdb4013441347d83b00feb does not work. No version changes or module changes have occured between these two (besides a treewide stdenv.is -> stdenv.hostPlatform.is). I tried to bisect a bit more but I keep getting cache misses and my laptop isn't particularly strong enough to build the 2k packages that it needs at each bisect step.

### Notify maintainers
@K900

### Service Status
```
○ pipewire-pulse.service - PipeWire PulseAudio
     Loaded: loaded (/etc/systemd/user/pipewire-pulse.service; linked-runtime; preset: enable>
    Drop-In: /nix/store/yfm03nfahy0wnawcyfag5dhd2nicidhb-user-units/pipewire-pulse.service.d
             └─overrides.conf
     Active: inactive (dead)
TriggeredBy: ● pipewire-pulse.socket
```
```
● pipewire-pulse.socket - PipeWire PulseAudio
     Loaded: loaded (/etc/systemd/user/pipewire-pulse.socket; enabled; preset: enabled)
    Drop-In: /nix/store/yfm03nfahy0wnawcyfag5dhd2nicidhb-user-units/pipewire-pulse.socket.d
             └─overrides.conf
     Active: active (listening) since Sat 2024-10-12 17:16:59 EDT; 32min ago
 Invocation: e7c0be4f6f054053827df56fd65d9576
   Triggers: ● pipewire-pulse.service
     Listen: /run/user/1000/pulse/native (Stream)
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/pipewire-pulse.socket

Oct 12 17:16:59 LAPTOP-3DT4F02 systemd[1741]: Listening on PipeWire PulseAudio.
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348155
