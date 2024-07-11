From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dante
Date: Thu, 11 Jul 2024 12:52:51 +0000
Message-ID: <326307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326307
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *aerc*

### Build log
```
Jul 11 14:40:39 laptop nixos-upgrade-start[3377]: dante>   CC       authneg.lo
Jul 11 14:40:40 laptop nixos-upgrade-start[3377]: dante>   CC       broken.lo
Jul 11 14:40:40 laptop nixos-upgrade-start[3377]: dante>   CC       client.lo
Jul 11 14:40:40 laptop nixos-upgrade-start[3377]: dante>   CC       clientconfig.lo
Jul 11 14:40:40 laptop nixos-upgrade-start[3377]: dante>   CC       clientprotocol.lo
Jul 11 14:40:40 laptop nixos-upgrade-start[3377]: dante>   CC       config.lo
Jul 11 14:40:41 laptop nixos-upgrade-start[3377]: dante>   CC       connectchild.lo
Jul 11 14:40:41 laptop nixos-upgrade-start[3377]: dante>   CC       debug.lo
Jul 11 14:40:41 laptop nixos-upgrade-start[3377]: dante>   CC       fmt.lo
Jul 11 14:40:41 laptop nixos-upgrade-start[3377]: dante>   CC       fmt_customer.lo
Jul 11 14:40:41 laptop nixos-upgrade-start[3377]: dante>   CC       fmt_protocol.lo
Jul 11 14:40:41 laptop nixos-upgrade-start[3377]: dante>   CC       gssapi.lo
Jul 11 14:40:41 laptop nixos-upgrade-start[3377]: dante> gssapi.c: In function 'gssapi_encode_write':
Jul 11 14:40:41 laptop nixos-upgrade-start[3377]: dante> gssapi.c:1044:23: warning: assignment discards 'const' qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdiscarded-qualifi>
Jul 11 14:40:41 laptop nixos-upgrade-start[3377]: dante>  1044 |    input_token.value  = msg;
Jul 11 14:40:41 laptop nixos-upgrade-start[3377]: dante>       |                       ^
Jul 11 14:40:41 laptop nixos-upgrade-start[3377]: dante> gssapi.c: In function 'gssapi_encode_write_udp':
Jul 11 14:40:41 laptop nixos-upgrade-start[3377]: dante> gssapi.c:1568:23: warning: assignment discards 'const' qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdiscarded-qualifi>
Jul 11 14:40:41 laptop nixos-upgrade-start[3377]: dante>  1568 |    input_token.value  = msg;
Jul 11 14:40:41 laptop nixos-upgrade-start[3377]: dante>       |                       ^
Jul 11 14:40:42 laptop nixos-upgrade-start[3377]: dante>   CC       hostcache.lo
Jul 11 14:40:42 laptop nixos-upgrade-start[3377]: dante>   CC       hostid.lo
Jul 11 14:40:42 laptop nixos-upgrade-start[3377]: dante>   CC       httpproxy.lo
Jul 11 14:40:42 laptop nixos-upgrade-start[3377]: dante>   CC       hw.lo
Jul 11 14:40:42 laptop nixos-upgrade-start[3377]: dante>   CC       iface.lo
Jul 11 14:40:42 laptop nixos-upgrade-start[3377]: dante>   CC       io.lo
Jul 11 14:40:42 laptop nixos-upgrade-start[3377]: dante>   CC       iobuf.lo
Jul 11 14:40:43 laptop nixos-upgrade-start[3377]: dante>   CC       ipv6.lo
Jul 11 14:40:43 laptop nixos-upgrade-start[3377]: dante>   CC       log.lo
Jul 11 14:40:43 laptop nixos-upgrade-start[3377]: dante> log.c:817:4: warning: 'format' attribute cannot be applied to a function that does not take variable arguments [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#ind>
Jul 11 14:40:43 laptop nixos-upgrade-start[3377]: dante>   817 |    int priority;
Jul 11 14:40:43 laptop nixos-upgrade-start[3377]: dante>       |    ^~~
Jul 11 14:40:43 laptop nixos-upgrade-start[3377]: dante> log.c: In function 'dolog':
Jul 11 14:40:43 laptop nixos-upgrade-start[3377]: dante> log.c:1178:19: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunuse>
Jul 11 14:40:43 laptop nixos-upgrade-start[3377]: dante>  1178 |             (void)write(fileno(stderr), buf, prefixlen + messagelen);
Jul 11 14:40:43 laptop nixos-upgrade-start[3377]: dante>       |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
Jul 11 14:40:43 laptop nixos-upgrade-start[3377]: dante>   CC       method.lo
Jul 11 14:40:43 laptop nixos-upgrade-start[3377]: dante>   CC       parse_util.lo
Jul 11 14:40:43 laptop nixos-upgrade-start[3377]: dante>   CC       protocol.lo
Jul 11 14:40:43 laptop nixos-upgrade-start[3377]: dante>   CC       serr.lo
Jul 11 14:40:44 laptop nixos-upgrade-start[3377]: dante>   CC       showconfig.lo
Jul 11 14:40:44 laptop nixos-upgrade-start[3377]: dante>   CC       sockaddr.lo
Jul 11 14:40:44 laptop nixos-upgrade-start[3377]: dante>   CC       socket.lo
Jul 11 14:40:44 laptop nixos-upgrade-start[3377]: dante>   CC       socketopt.lo
Jul 11 14:40:44 laptop nixos-upgrade-start[3377]: dante>   CC       sockopt.lo
Jul 11 14:40:45 laptop nixos-upgrade-start[3377]: dante>   CC       time.lo
Jul 11 14:40:45 laptop nixos-upgrade-start[3377]: dante>   CC       tostring.lo
Jul 11 14:40:45 laptop nixos-upgrade-start[3377]: dante>   CC       udp.lo
Jul 11 14:40:45 laptop nixos-upgrade-start[3377]: dante>   CC       udp_util.lo
Jul 11 14:40:45 laptop nixos-upgrade-start[3377]: dante>   CC       upnp.lo
Jul 11 14:40:46 laptop nixos-upgrade-start[3377]: dante> upnp.c: In function 'socks_initupnp':
Jul 11 14:40:46 laptop nixos-upgrade-start[3377]: dante> upnp.c:211:17: error: too few arguments to function 'UPNP_GetValidIGD'
Jul 11 14:40:46 laptop nixos-upgrade-start[3377]: dante>   211 |       devtype = UPNP_GetValidIGD(dev, &url, &data,
myaddr, sizeof(myaddr));
Jul 11 14:40:46 laptop nixos-upgrade-start[3377]: dante>       |                 ^~~~~~~~~~~~~~~~
Jul 11 14:40:46 laptop nixos-upgrade-start[3377]: dante> In file included from ../include/upnp.h:47,
Jul 11 14:40:46 laptop nixos-upgrade-start[3377]: dante>                  from upnp.c:49:
Jul 11 14:40:46 laptop nixos-upgrade-start[3377]: dante> /nix/store/vmzxminj8mwfw81whay2524c4b6w321q-miniupnpc-2.2.8/include/miniupnpc/miniupnpc.h:122:1: note: declared here
Jul 11 14:40:46 laptop nixos-upgrade-start[3377]: dante>   122 | UPNP_GetValidIGD(struct UPNPDev * devlist,
Jul 11 14:40:46 laptop nixos-upgrade-start[3377]: dante>       | ^~~~~~~~~~~~~~~~
Jul 11 14:40:46 laptop nixos-upgrade-start[3377]: dante> make[1]: *** [Makefile:623: upnp.lo] Error 1
Jul 11 14:40:46 laptop nixos-upgrade-start[3377]: dante> make[1]: Leaving directory '/build/dante-1.4.3/lib'
Jul 11 14:40:46 laptop nixos-upgrade-start[3377]: dante> make: *** [Makefile:429: all-recursive] Error 1
Jul 11 14:40:46 laptop nixos-upgrade-start[3377]: error: builder for '/nix/store/qpwdpa06skrfwjnxmjm731knz32swzvq-dante-1.4.3.drv' failed with exit code 2
Jul 11 14:41:23 laptop nixos-upgrade-start[3377]: error: 1 dependencies of derivation '/nix/store/0bzsf94xn3pbh4vsd2l6250cip3whal0-aerc-0.18.0.drv' failed to build
Jul 11 14:41:25 laptop nixos-upgrade-start[3377]: error: 1 dependencies of derivation '/nix/store/b2xlg6gv0g4aiskr0d3gnvw33dmb4dsa-system-path.drv' failed to build
Jul 11 14:45:03 laptop nixos-upgrade-start[3377]: error: 1 dependencies of derivation '/nix/store/wirpssnj4bv0a9zzsj2prx61zgnjvw47-nixos-system-laptop-24.11.20240709.feb2849.drv' failed to build
```
### Additional context

Add any other context about the problem here.

### Notify maintainers
@Shados

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.8, NixOS, 24.11 (Vicuna), 24.11.20240708.655a58a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/yzkx7gx2cn73dh3c7zg5rvgkp3yli1cd-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326307
