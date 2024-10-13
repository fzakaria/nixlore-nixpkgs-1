From: "jestro" <jestro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenVPN3 oauth2: failed to disconnect tunnel
Date: Sun, 13 Oct 2024 14:17:50 +0000
Message-ID: <348274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348274
X-GitHub-Login: jestro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Whenever running a config with oauth2 (microsoft) web-authentication:
```console
openvpn3 session-start --config ~/VPN/some.ovpn && openvpn3 session-auth
Using configuration profile from file: /home/jestro/VPN/some.ovpn
Session path: /net/openvpn/v3/sessions/2581d7f4s1246s412esb9a0s8e2181ff3630
Auth User name: correctuser
Auth Password: correctpass
** Aborted **
** ERROR ** Failed to disconnect tunnel (object does not exist)
```

### Steps To Reproduce
1. Have openvpn3 enabled as a program within your NixOS build.
```nix
  programs.openvpn3.enable = true;
```
2. Have openvpn3 as a package in systemPackages.
3. session-start a .ovpn config with oauth2 web authentication

### Expected behavior
Normally running this command should give:
```console
Using configuration profile from file: /home/debian/VPN/some.ovpn
Session path: /net/openvpn/v3/sessions/1be6f596sd7bas47e0saa43sb1b4f0245abc
Auth User name: correctuser
Auth Password: correctpass
Web based authentication required.
Could not open the URL automatically.
Open this URL to complete the connection: 
     auth url

Further manage this session using 'openvpn3 session-auth'
...
```
**Note: this was done in a Debian VM.**

### Additional context
- I tried turning off firewall.

### Notify maintainers
- @SCOTT-HAMILTON 
- @KFearsoff 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.11 (Vicuna), 24.11.20240809.5e0ca22`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/0jr2kk95c34c0b6yxi75q4fqgb43kqkm-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348274
