From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cloudflared` service goes down until manually restarted after an outage
Date: Sun, 15 Dec 2024 01:11:38 +0000
Message-ID: <365275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365275
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I had a power outage and `cloudflared` tunnel did not go up automatically after both power and Internet were restored. I think the reason is that the Internet took a while to go up after power went out.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Add a `cloudflared` tunnel to `configuration.nix`:
```nix
  services.cloudflared = {
      enable = true;
      tunnels = {
        "xyz" = {
          credentialsFile = "/var/lib/cloudflared/xyz.json";
          default = "http_status:404";
        };
      };
    };
```
2. Ensure it works
3. Stop the service
4. Disable your router
5. Start the service
6. Observe `journalctl -u cloudflared-tunnel-xyz.service -n 100 -f`

## Expected behavior

Service is restarted indefinitely until you reenable the router

## Actual behavior

It gives up after a few tries

## Screenshots

![image](https://github.com/user-attachments/assets/fac8625a-8408-449c-8600-59adc3a76e24)

## Additional context
```
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z ERR edge discovery: error looking up Cloudflare edge IPs: the DNS query failed error="lookup _v2-origintunneld._tcp.argotunnel.com on [::1]:53: read udp [::1]:47964->[::1]:53: read: connection refused" event=0
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z ERR Please try the following things to diagnose this issue: event=0
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z ERR   1. ensure that argotunnel.com is returning "origintunneld" service records. event=0
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z ERR      Run your system's equivalent of: dig srv _origintunneld._tcp.argotunnel.com event=0
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z ERR   2. ensure that your DNS resolver is not returning compressed SRV records. event=0
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z ERR      See GitHub issue https://github.com/golang/go/issues/27546 event=0
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z ERR      For example, you could use Cloudflare's 1.1.1.1 as your resolver: event=0
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z ERR      https://developers.cloudflare.com/1.1.1.1/setting-up-1.1.1.1/ event=0
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z INF Starting metrics server on 127.0.0.1:43657/metrics
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z ERR edge discovery: error looking up Cloudflare edge IPs: the DNS query failed error="lookup _v2-origintunneld._tcp.argotunnel.com on [::1]:53: read udp [::1]:40758->[::1]:53: read: connection refused" event=0
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z ERR Please try the following things to diagnose this issue: event=0
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z ERR   1. ensure that argotunnel.com is returning "origintunneld" service records. event=0
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z ERR      Run your system's equivalent of: dig srv _origintunneld._tcp.argotunnel.com event=0
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z ERR   2. ensure that your DNS resolver is not returning compressed SRV records. event=0
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z ERR      See GitHub issue https://github.com/golang/go/issues/27546 event=0
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z ERR      For example, you could use Cloudflare's 1.1.1.1 as your resolver: event=0
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z ERR      https://developers.cloudflare.com/1.1.1.1/setting-up-1.1.1.1/ event=0
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z INF Tunnel server stopped
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z ERR Initiating shutdown error="Could not lookup srv records on _v2-origintunneld._tcp.argotunnel.com: lookup _v2-origintunneld._tcp.argotunnel.com on [::1]:53: read udp [::1]:40758->[::1]:53: read: connection refused"
Dec 14 20:29:02 BorgCloud cloudflared[1195]: 2024-12-14T20:29:02Z INF Metrics server stopped
Dec 14 20:29:02 BorgCloud cloudflared[1195]: Could not lookup srv records on _v2-origintunneld._tcp.argotunnel.com: lookup _v2-origintunneld._tcp.argotunnel.com on [::1]:53: read udp [::1]:40758->[::1]:53: read: connection refused
Dec 14 20:29:02 BorgCloud systemd[1]: cloudflared-tunnel-16e8fd15-2b1e-45a3-839f-7c91c233016a.service: Main process exited, code=exited, status=1/FAILURE
Dec 14 20:29:02 BorgCloud systemd[1]: cloudflared-tunnel-16e8fd15-2b1e-45a3-839f-7c91c233016a.service: Failed with result 'exit-code'.
Dec 14 20:29:02 BorgCloud systemd[1]: cloudflared-tunnel-16e8fd15-2b1e-45a3-839f-7c91c233016a.service: Consumed 59ms CPU time, received 0B IP traffic, sent 1.5K IP traffic.
Dec 14 20:29:03 BorgCloud systemd[1]: cloudflared-tunnel-16e8fd15-2b1e-45a3-839f-7c91c233016a.service: Scheduled restart job, restart counter is at 5.
Dec 14 20:29:03 BorgCloud systemd[1]: cloudflared-tunnel-16e8fd15-2b1e-45a3-839f-7c91c233016a.service: Start request repeated too quickly.
Dec 14 20:29:03 BorgCloud systemd[1]: cloudflared-tunnel-16e8fd15-2b1e-45a3-839f-7c91c233016a.service: Failed with result 'exit-code'.
Dec 14 20:29:03 BorgCloud systemd[1]: Failed to start cloudflared-tunnel-16e8fd15-2b1e-45a3-839f-7c91c233016a.service.
Dec 14 20:29:03 BorgCloud systemd[1]: cloudflared-tunnel-16e8fd15-2b1e-45a3-839f-7c91c233016a.service: Consumed 59ms CPU time, received 0B IP traffic, sent 1.5K IP traffic.
```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.11, NixOS, 24.11 (Vicuna), 24.11.711150.314e12ba369c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager, nixos-24.11, plasma-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@Stunkymonkey @anpin @0x4A6F

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365275
