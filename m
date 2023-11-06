From: "Peetz0r" <Peetz0r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Smokeping doesn't (re)start thttpd.service when it should
Date: Mon, 06 Nov 2023 23:02:14 +0000
Message-ID: <265953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265953
X-GitHub-Login: Peetz0r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When `smokeping.service` gets stopped and started (such as by `nixos-rebuild switch`) and you have `services.smokeping.webService` enabled, then `thttpd` should (re)start. But it doesn't.

Note, when I do `systemctl restart smokeping.service` then both services do properly restart.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable smokeping
2. Make sure `services.smokeping.webService` is enabled (which is the default)
3. Try to do things like adding targets, via `nixos-rebuild switch`
  3a. Notice `stopping the following units: smokeping.service` which also (silently) stops `thttpd.service`
  3b. Notice `starting the following units: smokeping.service` which doesn't start `thttpd.service`
  3c. Confusingly stare at non-responsive webpage while the service seems running fine, until you realiset that there's a separate webserver service involved.

### Expected behavior
`thttpd.service` should either not stop when not required to stop, or (re)start when required to be running.

### Additional context
I see two possible solutions:
1. remove "requires smokeping" from the thttpd service
2. add "requires thttpd" to the smokeping service

### Notify maintainers

@erictapen @nh2 

### Metadata

```console
peter@niks ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.05 (Stoat), 23.05.4726.aeefe2054617`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-23.05-small"`
 - channels(peter): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265953
