From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: add TLS ALPN challenge
Date: Tue, 22 Oct 2024 08:42:09 +0000
Message-ID: <340136.c2428643793@nixpkgs.nixlore.dev>
In-Reply-To: <340136@nixpkgs.nixlore.dev>
References: <340136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340136#issuecomment-2428643793
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is related to my changes here or something else with my setup, but I occasionally see the following systemd error after `nixos-rebuild switch`:

```log
Job for acme-finished-myfqdn.target canceled.
the following new units were started: libvirtd.service
warning: the following units failed: acme-myfqdn.service

× acme-myfqdn.service - Renew ACME certificate for myfqdn
     Loaded: loaded (/etc/systemd/system/acme-myfqdn.service; enabled; preset: enabled)
     Active: failed (Result: signal) since Tue 2024-10-22 10:37:54 CEST; 227ms ago
TriggeredBy: ● acme-myfqdn.timer
    Process: 109294 ExecStart=/nix/store/bvssciwgsrvs45pl61399pyyi0vqgd2w-unit-script-acme-myfqdn-start/bin/acme-myfqdn-start (code=exited, status=0/SUCCESS)
    Process: 109446 ExecStartPost=/nix/store/dd99d0baghb411xlfavqkka18csi2glf-acme-postrun (code=killed, signal=TERM)
   Main PID: 109294 (code=exited, status=0/SUCCESS)
         IP: 5.2K in, 1.1K out
        CPU: 133ms

Okt 22 10:37:54 yann-desktop-nixos acme-myfqdn-start[109294]: + mv domainhash.txt certificates/
Okt 22 10:37:54 yann-desktop-nixos acme-myfqdn-start[109294]: + chown acme:nginx certificates/domainhash.txt certificates/myfqdn.crt certificates/myfqdn.issuer.crt certificates/myfqdn.json certificates/myfqdn.key
Okt 22 10:37:54 yann-desktop-nixos acme-myfqdn-start[109294]: + cmp -s certificates/myfqdn.crt out/fullchain.pem
Okt 22 10:37:54 yann-desktop-nixos acme-myfqdn-start[109294]: + chmod 640 out/cert.pem out/chain.pem out/fullchain.pem out/full.pem out/key.pem
Okt 22 10:37:54 yann-desktop-nixos acme-myfqdn-start[109294]: + echo 'Releasing lock /run/acme/1.lock'
Okt 22 10:37:54 yann-desktop-nixos acme-myfqdn-start[109294]: Releasing lock /run/acme/1.lock
Okt 22 10:37:54 yann-desktop-nixos systemd[1]: acme-myfqdn.service: Control process exited, code=killed, status=15/TERM
Okt 22 10:37:54 yann-desktop-nixos systemd[1]: acme-myfqdn.service: Failed with result 'signal'.
Okt 22 10:37:54 yann-desktop-nixos systemd[1]: Stopped Renew ACME certificate for myfqdn.
Okt 22 10:37:54 yann-desktop-nixos systemd[1]: acme-myfqdn.service: Consumed 133ms CPU time, received 5.1K IP traffic, sent 1.1K IP traffic.
warning: error(s) occurred while switching to the new configuration
```

The interesting part seems to be `acme-myfqdn.service: Control process exited, code=killed, status=15/TERM`.

This only happens sometimes, feels like a race condition somewhere. When I restart the service manually, no error. 🤷
