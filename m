From: "elratt0r" <elratt0r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cockpit parameter services.cockpit.port is not honored anymore
Date: Sun, 05 Jan 2025 20:32:38 +0000
Message-ID: <371245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371245
X-GitHub-Login: elratt0r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When setting a port with [services.cockpit.port](https://search.nixos.org/options?channel=24.11&show=services.cockpit.port&from=0&size=50&sort=relevance&type=packages&query=cockpit), the port stays on the default tcp/9090.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Enable cockpit package and set a different port
```
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    cockpit
  ];
  services.cockpit = {
    enable = true;
    port = 80;
  };
}
```
2. switch to config

3. Observe "Listen" in systemd status
```
[root@nixos:~]# systemctl status cockpit.socket
● cockpit.socket - Cockpit Web Service Socket
     Loaded: loaded (/etc/systemd/system/cockpit.socket; enabled; preset: ignored)
    Drop-In: /nix/store/zagkwj3h5aa5795qi46xjx64bkmwgqd1-system-units/cockpit.socket.d
             └─overrides.conf
     Active: active (listening) since Sun 2025-01-05 21:03:14 CET; 26min ago
 Invocation: 55263513ec454452b811c5d9ace07735
   Triggers: ● cockpit.service
       Docs: man:cockpit-ws(8)
     Listen: [::]:9090 (Stream)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
      Tasks: 0 (limit: 9425)
     Memory: 8K (peak: 1.8M)
        CPU: 33ms
     CGroup: /system.slice/cockpit.socket
```
## Expected behavior

Cockpit socket should listen on the port assigned in the configuration.

## Additional context

Changes in PR [369266](https://github.com/NixOS/nixpkgs/pull/369266) removed some generators, see also [here](https://github.com/NixOS/nixpkgs/pull/369266#discussion_r1903323103) in detail.

Workaround:
```
  systemd.sockets."cockpit" = {
    socketConfig = {
      ListenStream = 80;
    };
  };
```
Does not overwrite the listen on 9090 but at least adds another extra listening socket.

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 24.11 (Vicuna), 24.11.712431.cbd8ec4de446`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
## Notify maintainers

@lucasew

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371245
