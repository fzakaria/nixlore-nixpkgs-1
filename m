From: "dskprt" <dskprt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apacheHttp: httpd.service failing to start after enabling SSL
Date: Tue, 26 Nov 2024 19:24:50 +0000
Message-ID: <359377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359377
X-GitHub-Login: dskprt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When enabling SSL in Apache httpd via `listen.*.ssl`, `virtualHosts.*.onlySSL` or `virtualHosts.*.addSSL`, the httpd service refuses to start

## Steps To Reproduce

Steps to reproduce the behavior:

1. Create a simple httpd configuration:
```nix
services.httpd = {
                enable = true;

                virtualHosts = {
                        "<hostname>" = {
                                listen = [
                                        {
                                                ip = "0.0.0.0";
                                                port = 443;
                                                ssl = false;
                                        }
                                ];

                                sslServerCert = "/[...]/cert.pem";
                                sslServerKey = "/[...]/key.pem";
                        };
                };
        };
```
2. Switch to new configuration with `sudo nixos-rebuild switch [...]`
3. httpd.service starts normally
4. Change `ssl = false;` to `ssl = true;`
5. Switch to new configuration
6. Service refuses to start:
`restarting sysinit-reactivation.target
starting the following units: httpd.service
Failed to start httpd.service
warning: error(s) occurred while switching to the new configuration`

## Expected behavior

The service should start normally with SSL enabled as it did without SSL

## Additional context

* I cannot get httpd to work no matter if I use `ssl`, `onlySSL`, or `addSSL`
* My SSL certificate and private key are obtained directly from Cloudflare
* httpd produces no logs in `/var/log/httpd`, so I can't check for any errors
* I cannot check the configuration with `apachectl`:
`$ apachectl configtest
httpd: Syntax error on line 4 of /etc/httpd/httpd.conf: DefaultRuntimeDir must be a valid directory, absolute or relative to ServerRoot`
(I think this may be because of the way nix works internally?`

Output of service status before enabling SSL:
```
$ systemctl status httpd
● httpd.service - Apache HTTPD
     Loaded: loaded (/etc/systemd/system/httpd.service; enabled; preset: ignored)
     Active: active (running) since Tue 2024-11-26 20:05:51 CET; 20s ago
 Invocation: b9079136bf0e4f97a885b4ed1bfa28d1
    Process: 18211 ExecStartPre=/nix/store/hzjbsyamp1c1ar8gd0901ya5q4frvkmx-unit-script-httpd-pre-start/bin/httpd-pre-start (code=exited, status=0/SUCCESS)
    Process: 18222 ExecStart=httpd -f /etc/httpd/httpd.conf (code=exited, status=0/SUCCESS)
   Main PID: 18240 (httpd)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
      Tasks: 158 (limit: 28705)
     Memory: 10.8M (peak: 11.5M)
        CPU: 46ms
     CGroup: /system.slice/httpd.service
             ├─18240 httpd -f /etc/httpd/httpd.conf
             ├─18245 httpd -f /etc/httpd/httpd.conf
             ├─18246 httpd -f /etc/httpd/httpd.conf
             ├─18250 httpd -f /etc/httpd/httpd.conf
             └─18277 httpd -f /etc/httpd/httpd.conf

Nov 26 20:05:51 localhost systemd[1]: Starting Apache HTTPD...
Nov 26 20:05:51 localhost systemd[1]: httpd.service: Can't open PID file /run/httpd/httpd.pid (yet?) after start: No such file or directory
Nov 26 20:05:51 localhost systemd[1]: Started Apache HTTPD.
```
Output of service status after enabling SSL:
```
$ systemctl status httpd
● httpd.service - Apache HTTPD
     Loaded: loaded (/etc/systemd/system/httpd.service; enabled; preset: ignored)
     Active: activating (auto-restart) (Result: exit-code) since Tue 2024-11-26 20:08:59 CET; 2s ago
 Invocation: 8b5d02f18e134ba7a56b74c10cf3f72f
    Process: 20479 ExecStartPre=/nix/store/hzjbsyamp1c1ar8gd0901ya5q4frvkmx-unit-script-httpd-pre-start/bin/httpd-pre-start (code=exited, status=0/SUCCESS)
    Process: 20484 ExecStart=httpd -f /etc/httpd/httpd.conf (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 2.6M
        CPU: 30ms
```
## Metadata
```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.0, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`
```
## Notify maintainers

@lovek323 (package)
@ThinkChaos (module)

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359377
