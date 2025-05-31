From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sat, 31 May 2025 15:46:20 +0000
Message-ID: <361571.c2925352442@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2925352442
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jwiegley upstream has fixed the DNS port issue impressively quickly, so I've updated the pi-hole package to 6.1. That should fix your test case.

It indeed fixes the error I was seeing, but things have now moved to a new error. This is after restarting pihole-ftl.service, which reports that it is running:
```
Communication error. Is FTL running?
+ exit 1
+ echo 'Retrying API shortly...'
Retrying API shortly...
+ /nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/sleep .5s
+ LoginAPI
+ '[' -z '' ']'
+ TestAPIAvailability
+ local chaos_api_list authResponse authStatus authData apiAvailable DNSport utilsfile
+ readonly utilsfile=/nix/store/kzzsyyvsnbnlrarkz0fc6z3456apdz53-pihole-6.1/usr/share/pihole/advanced/Scripts/utils.sh
+ utilsfile=/nix/store/kzzsyyvsnbnlrarkz0fc6z3456apdz53-pihole-6.1/usr/share/pihole/advanced/Scripts/utils.sh
+ . /nix/store/kzzsyyvsnbnlrarkz0fc6z3456apdz53-pihole-6.1/usr/share/pihole/advanced/Scripts/utils.sh
++ getFTLConfigValue dns.port
++ /nix/store/r7059n9gjyacwk02pmkkx2wlcpr8rg3l-pihole-ftl-6.1/bin/pihole-FTL --config -q dns.port
+ DNSport=5353
++ /nix/store/vamfsrs9sqhibjcxdqzivmhwhlw0chc8-bind-9.20.7-dnsutils/bin/dig +short -p 5353 chaos txt local.api.ftl @127.0.0.1
+ chaos_api_list=';; Warning: Message parser reports malformed message packet.'
+ '[' -z ';; Warning: Message parser reports malformed message packet.' ']'
+ '[' ' Warning: Message parser reports malformed message packet.' '!=' ';; Warning: Message parser reports malformed message packet.' ']'
+ echo 'Communication error. Is FTL running?'
Communication error. Is FTL running?
+ exit 1
May 31 08:43:44 vulcan systemd[1]: pihole-ftl-setup.service: Main process exited, code=exited, status=1/FAILURE
░░ Subject: Unit process exited
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ An ExecStart= process belonging to unit pihole-ftl-setup.service has exited.
```
