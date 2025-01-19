From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: earlyoom: not notifying with enableNotifications
Date: Sun, 19 Jan 2025 04:29:51 +0000
Message-ID: <374959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374959
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

earlyoom has a notification feature when ran with `-n`, e.g.
```bash
nix-shell -p "python3.withPackages (ps: with ps; [ numpy ])"
[nix-shell:~]$ python -c "import numpy; numpy.zeros(1 << 32) + 1"
Terminated
```
This notifies when I run it myself with `earlyoom -n` but not through the nixos module's systemd service.

### Steps to reproduce

Use a configuration like this
```nix
{
  services.earlyoom = {
    enable = true;
    enableNotifications = true;
  };
}
```
and trigger an oom with the above, say.

### Expected behaviour

provide a notification

### Screenshots

_No response_

### Relevant log output
```console
Jan 18 23:20:01 tetuya earlyoom[15704]: Failed to open connection to "system" message bus: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
```
### Additional context

my guess is that the [upstream service](https://github.com/rfjakob/earlyoom/blob/d38e29b8b91c5043ad70875f35f933973cc4df3a/earlyoom.service.in#L22-L25) uses `DynamicUser=true`, while systembus-notify is a user script, which prevents earlyoom from sending the dbus message when not ran as the current user.
```ini
# Hardening. Deny everything we don't use.

# Run as an unprivileged user with random user id.
DynamicUser=true
```
> To actually see the notifications in your GUI session, you need to have [systembus-notify](https://github.com/rfjakob/systembus-notify) running as your user.

changing earlyoom to a user script seems to break it entirely. not sure what the systemd way of fixing this is.

https://github.com/NixOS/nixpkgs/blob/5df43628fdf08d642be8ba5b3625a6c70731c19c/nixos/modules/services/system/earlyoom.nix#L171
```diff
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -168,7 +168,7 @@ in

     systemd.packages = [ cfg.package ];

-    systemd.services.earlyoom = {
+    systemd.user.services.earlyoom = {
       overrideStrategy = "asDropin";

       wantedBy = [ "multi-user.target" ];
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 25.05 (Warbler), 25.05.20250116.5df4362`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/l9nb64iii15y0nr37qrs1cfm6rlpg6gh-source`

### Notify maintainers

cc @oxalica @AndersonTorres

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374959
