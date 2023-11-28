From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualisation.containers.enable=true && virtualisation.podman.enable=false causes network connectivity fail in containers run by root
Date: Tue, 28 Nov 2023 18:39:45 +0000
Message-ID: <270711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270711
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I am using https://github.com/eventure/hide.client.linux together with `virtualisation.containers.enable = true;`. I was observing strange behavior that containers run by user (`podman`) have everything working, but containers run with `sudo podman` do not. Took me some time to figure this out.

### Steps To Reproduce
Steps to reproduce the behavior:
1. /etc/nixos/configuration.nix
```
environment.systemPackages = [pkgs.podman];
virtualisation.containers.enable = true;
```
1. Run `hide.client.linux connect`
1. Observe results from `podman run --rm -it curlimages/curl -I 1 51.195.100.161`
1. Observe results from `sudo podman run --rm -it curlimages/curl --connect-timeout 1 51.195.100.161`

### Current behavior
When running podman with sudo, following happens
```
curl: (28) Failed to connect to 51.195.100.161 port 80 after 1000 ms: Timeout was reached
```

### Expected behavior
This should happen in both cases, currently happens in first case only.
```
HTTP/1.1 301 Moved Permanently
Server: nginx
Date: Tue, 28 Nov 2023 18:34:28 GMT
Content-Type: text/html
Content-Length: 162
Connection: keep-alive
Location: https://hide.me
```

### Additional context
After adding `virtualisation.podman.enable = true;`, problem is gone

### Notify maintainers

@NixOS/podman 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.58, NixOS, 24.05 (Uakari), 24.05.20231124.5a09cb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(gadelat): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270711
