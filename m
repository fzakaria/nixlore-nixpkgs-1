From: "lucat1" <lucat1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-resolved EACCESS when sending DNS over VPN
Date: Sun, 17 Nov 2024 09:57:10 +0000
Message-ID: <356678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356678
X-GitHub-Login: lucat1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I'm using `networkmanager`, `networkmanager-openconnect` and `openconnect` to connect to an institutional VPN. I can connect through NetworkManager and the interface is set-up properly. IP communication works perfectly. `systemd-resolved` is running and correctly picks up the new interface and its DNS servers and search domains.

Unfortunately, any request sent to a domain using the DNS server reachable through the tap device (VPN) results in an `EACCESS` (Permission Denied) error.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Connect to any VPN using (NetworkManager+) openconnect
2. Ensure you're using `resolved` and that the DNS servers for the VPN have been picked up
3. Query any subdomain under the VPN search domain.

## Expected behavior

DNS requests forwarded over the `tun0` interface should just work. I believe currently some permissions for the `systemd-resolved` user likely are missing.

## Screenshots

`resolvctl` output:
```
Global
           Protocols: +LLMNR +mDNS DNSOverTLS=opportunistic DNSSEC=allow-downgrade/supported
    resolv.conf mode: stub
  Current DNS Server: 1.1.1.1#one.one.one.one
         DNS Servers: 1.1.1.1#one.one.one.one 1.0.0.1#one.one.one.one
Fallback DNS Servers: 1.1.1.1#one.one.one.one 1.0.0.1#one.one.one.one
          DNS Domain: ~.

Link 2 (wlp1s0)
    Current Scopes: LLMNR/IPv4 LLMNR/IPv6 mDNS/IPv4 mDNS/IPv6
         Protocols: -DefaultRoute +LLMNR +mDNS DNSOverTLS=opportunistic DNSSEC=allow-downgrade/supported

Link 4 (tun0)
    Current Scopes: DNS LLMNR/IPv4 LLMNR/IPv6 mDNS/IPv4 mDNS/IPv6
         Protocols: +DefaultRoute +LLMNR +mDNS DNSOverTLS=opportunistic DNSSEC=allow-downgrade/supported
Current DNS Server: 2001:67c:10ec::c
       DNS Servers: 129.132.98.12 129.132.250.2 2001:67c:10ec::c
        DNS Domain: ethz.ch
```
Verbose logging from `systemd-resolved` after running `resolvectl query chat.ethz.ch`:
```
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Got message type=method_call sender=:1.273 destination=org.freedesktop.resolve1 path=/org/freedesktop/resolve1 interface=org.freedesktop.resolve1.Manager member=ResolveHostname  cookie=2 reply_cookie=0 signature=isit error-name=n/a error-message=n/a
Nov 17 10:51:27 voodoo systemd-resolved[15589]: idn2_lookup_u8: chat.ethz.ch → chat.ethz.ch
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Sent message type=method_call sender=n/a destination=org.freedesktop.DBus path=/org/freedesktop/DBus interface=org.freedesktop.DBus member=GetConnectionUnixProcessID cookie=51 reply_cookie=0 signature=s error-name=n/a error-message=n/a
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Got message type=method_return sender=org.freedesktop.DBus destination=:1.231 path=n/a interface=n/a member=n/a  cookie=28 reply_cookie=51 signature=u error-name=n/a error-message=n/a
Nov 17 10:51:27 voodoo systemd-resolved[15589]: D-Bus hostname resolution request from client PID 18146 (resolvectl) with UID 0
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Looking up RR for chat.ethz.ch IN A.
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Looking up RR for chat.ethz.ch IN AAAA.
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Sent message type=method_call sender=n/a destination=org.freedesktop.DBus path=/org/freedesktop/DBus interface=org.freedesktop.DBus member=AddMatch cookie=52 reply_cookie=0 signature=s error-name=n/a error-message=n/a
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Sent message type=method_call sender=n/a destination=org.freedesktop.DBus path=/org/freedesktop/DBus interface=org.freedesktop.DBus member=GetNameOwner cookie=53 reply_cookie=0 signature=s error-name=n/a error-message=n/a
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Got message type=method_return sender=org.freedesktop.DBus destination=:1.231 path=n/a interface=n/a member=n/a  cookie=30 reply_cookie=53 signature=s error-name=n/a error-message=n/a
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Cache miss for chat.ethz.ch IN A
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Firing regular transaction 13712 for <chat.ethz.ch IN A> scope dns on tun0/* (validate=yes).
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Using feature level TLS+EDNS0+DO for transaction 13712.
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Using DNS server 2001:67c:10ec::c for transaction 13712.
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Sending query via TCP since UDP isn't supported or DNS-over-TLS is selected.
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Using feature level TLS+EDNS0+DO for transaction 13712.
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Announcing packet size 1312 in egress EDNS(0) packet.
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Cache miss for chat.ethz.ch IN AAAA
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Firing regular transaction 33347 for <chat.ethz.ch IN AAAA> scope dns on tun0/* (validate=yes).
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Using feature level TLS+EDNS0+DO for transaction 33347.
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Using DNS server 2001:67c:10ec::c for transaction 33347.
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Sending query via TCP since UDP isn't supported or DNS-over-TLS is selected.
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Using feature level TLS+EDNS0+DO for transaction 33347.
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Announcing packet size 1312 in egress EDNS(0) packet.
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Got message type=method_return sender=org.freedesktop.DBus destination=:1.231 path=n/a interface=n/a member=n/a  cookie=29 reply_cookie=52 signature=n/a error-name=n/a error-message=n/a
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Match type='signal',sender='org.freedesktop.DBus',path='/org/freedesktop/DBus',interface='org.freedesktop.DBus',member='NameOwnerChanged',arg0=':1.273' successfully installed.
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Regular transaction 33347 for <chat.ethz.ch IN AAAA> on scope dns on tun0/* now complete with <EACCES> from none (unsigned; non-confidential).
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Regular transaction 13712 for <chat.ethz.ch IN A> on scope dns on tun0/* now complete with <EACCES> from none (unsigned; non-confidential).
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Freeing transaction 33347.
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Sent message type=error sender=n/a destination=:1.273 path=n/a interface=n/a member=n/a cookie=54 reply_cookie=2 signature=s error-name=org.freedesktop.DBus.Error.AccessDenied error-message=Lookup failed due to system error: Permission denied
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Sent message type=method_call sender=n/a destination=org.freedesktop.DBus path=/org/freedesktop/DBus interface=org.freedesktop.DBus member=RemoveMatch cookie=55 reply_cookie=0 signature=s error-name=n/a error-message=n/a
Nov 17 10:51:27 voodoo systemd-resolved[15589]: Freeing transaction 13712.
```
## Additional context

Here is my `resolved` and `networking` configs:
```nix
{
  networking = {
    hostName = "box";
    firewall.enable = true;
    nameservers = ["1.1.1.1#one.one.one.one" "1.0.0.1#one.one.one.one"];
    networkmanager.enable = true;
    };
  };
  services.resolved = {
    enable = true;
    dnssec = "allow-downgrade";
    domains = ["~."];
    fallbackDns = ["1.1.1.1#one.one.one.one" "1.0.0.1#one.one.one.one"];
    dnsovertls = "opportunistic";
  };
}
```
## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.05 (Uakari), 24.05.20241110.9256f7c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/9g88fck8ggiah5znz5xn2kxzfr6l7cdq-source`
```
## Notify maintainers

@jtojnar, @domenkozar, @obadz (`networkmanager`, `networkmanager-openconnect`)
@flokli, @Kloenk

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356678
