From: "Lyamc" <Lyamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hickory-dns failing due to missing config options and defaults
Date: Sun, 08 Dec 2024 12:40:58 +0000
Message-ID: <362891.c2525763976@nixpkgs.nixlore.dev>
In-Reply-To: <362891@nixpkgs.nixlore.dev>
References: <362891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362891#issuecomment-2525763976
X-GitHub-Login: Lyamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I've never tried to test a nixpkg PR before, really struggling with getting it to work right.

With that being said, I tested the following `/etc/hickory-dns/config.toml` by just running the service manually (not using nixos-rebuild) and it worked, so as long as I can either point it to an existing config or have the following
```
      {
        zone = ".";
        zone_type = "Forward";
        allow_update = true;
        stores = {
          type = "forward";
          name_servers = [
            {
              socket_addr = "1.1.1.1:53";
              protocol = "udp";
              trust_negative_responses = false;
            }
            {
              socket_addr = "1.1.1.1:53";
              protocol = "tcp";
              trust_negative_responses = false;
            }
          ];
        };
      }
```
Write the following TOML
```
[[zones]]
zone = "."
zone_type = "Forward"
stores = { type = "forward", name_servers = [{ socket_addr = "1.1.1.1:53", protocol = "udp", trust_negative_responses = false },
                                             { socket_addr = "1.1.1.1:53", protocol = "tcp", trust_negative_responses = false }] }
```
Then it should work just fine.
```
dig @127.0.0.1 google.com
```
```
; <<>> DiG 9.18.28 <<>> @127.0.0.1 google.com
; (1 server found)
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: NOERROR, id: 13606
;; flags: qr rd ra; QUERY: 1, ANSWER: 1, AUTHORITY: 0, ADDITIONAL: 1

;; OPT PSEUDOSECTION:
; EDNS: version: 0, flags: do; udp: 1232
;; QUESTION SECTION:
;google.com.                    IN      A

;; ANSWER SECTION:
google.com.             219     IN      A       142.250.191.206

;; Query time: 39 msec
;; SERVER: 127.0.0.1#53(127.0.0.1) (UDP)
;; WHEN: Sun Dec 08 06:36:18 CST 2024
;; MSG SIZE  rcvd: 65
```
