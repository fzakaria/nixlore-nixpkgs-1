From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire: `socketActivation = false` does not fully disable socket activation
Date: Sun, 25 Feb 2024 09:52:52 +0000
Message-ID: <291318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291318
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
- `socketActivation = false` only prevents the _first_ pipewire activation within a user's session, but after pipewire has been activated and then deactivated (some other way), it does not prevent future socket activations.

### Steps To Reproduce
Steps to reproduce the behavior:
1. deploy a system with `services.pipewire = { enable = true; socketActivation = false; };`
2. start and stop the pipewire service: `systemctl --user start pipewire.service ; systemctl --user stop pipewire.service`
3. see that the socket unit is active: `systemctl status pipewire.socket`
3.a. alternatively: launch a pipewire-capable media player, or redo the above with pipewire-pulse & launch a pulseaudio media player: observe that pipewire.service is now running again.


### Expected behavior
`socketActivation = false` should disable `pipewire.service`'s dependency on `pipewire.socket`. an intuitive use for `socketActivation = false` is if the user is manually managing the service lifetime. that `socketActivation = false` isn't enough to prevent pipewire.service from being implicitly (re-)activated is surprising.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
- socket activation for pipewire seems to be an assumption made by upstream. `systemctl --user cat pipewire.service`:
```ini
$ systemctl cat --user pipewire
# /etc/systemd/user/pipewire.service
[Unit]
Description=PipeWire Multimedia Service

# We require pipewire.socket to be active before starting the daemon, because
# while it is possible to use the service without the socket, it is not clear
# why it would be desirable.
#
# A user installing pipewire and doing `systemctl --user start pipewire`
# will not get the socket started, which might be confusing and problematic if
# the server is to be restarted later on, as the client autospawn feature
# might kick in. Also, a start of the socket unit will fail, adding to the
# confusion.
#
# After=pipewire.socket is not needed, as it is already implicit in the
# socket-service relationship, see systemd.socket(5).
Requires=pipewire.socket
```

### Notify maintainers

@NixOS/freedesktop @K900

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.18, NixOS, 24.05 (Uakari), 24.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/infnhcrznz7r5ns1lj9l857p1pmg0iin-s9wj3vq60p57kgqghjb4z1nwh31wm5yd-nixpkgs-patched-uninsane`
```
(i'm on nixpkgs master from yesterday: b66514c14e85cd7d853d6dbbf1a421ba232eff10)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291318
