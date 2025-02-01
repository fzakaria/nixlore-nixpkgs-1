From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.78.1 -> 1.80.0
Date: Sat, 01 Feb 2025 17:40:24 +0000
Message-ID: <378141.c2629042053@nixpkgs.nixlore.dev>
In-Reply-To: <378141@nixpkgs.nixlore.dev>
References: <378141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378141#issuecomment-2629042053
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg build log shows that `tailscale.tests.headscale` on aarch64-linux expects network connections. This might need to be addressed before we merge this PR. It's strange that it fails on aarch64-linux but not x86_64-linux.

```
error: builder for '/nix/store/jj8s14cq1c4h9zp5v875ij6qqlbznv99-vm-test-run-headscale.drv' failed with exit code 143;
       last 25 log lines:
       > headscale: Guest root shell did not produce any data yet...
       > headscale:   To debug, enter the VM and run 'systemctl status backdoor.service'.
       > headscale: Guest root shell did not produce any data yet...
       > headscale:   To debug, enter the VM and run 'systemctl status backdoor.service'.
       > peer1 # [ 3582.731910] tailscaled[733]: logtail: dial "log.tailscale.com:443" failed: dial tcp: lookup log.tailscale.com on 10.0.2.3:53: read udp 10.0.2.15:36840->10.0.2.3:53: i/o timeout (in 10.124s), trying bootstrap...
       > peer2 # [ 3587.591900] tailscaled[733]: logtail: dial "log.tailscale.com:443" failed: dial tcp: lookup log.tailscale.com on 10.0.2.3:53: read udp 10.0.2.15:52418->10.0.2.3:53: i/o timeout (in 10.185s), trying bootstrap...
       > peer1 # [ 3592.852068] tailscaled[733]: trying bootstrapDNS("derp2f.tailscale.com", "208.111.34.178") for "log.tailscale.com" ...
       > peer1 # [ 3592.956016] tailscaled[733]: bootstrapDNS("derp2f.tailscale.com", "208.111.34.178") for "log.tailscale.com" error: Get "https://derp2f.tailscale.com/bootstrap-dns?q=log.tailscale.com": dial tcp 208.111.34.178:443: connect: network is unreachable
       > peer1 # [ 3593.058903] tailscaled[733]: trying bootstrapDNS("derp8d.tailscale.com", "2a03:b0c0:1:d0::e08:e001") for "log.tailscale.com" ...
       > peer1 # [ 3593.331501] tailscaled[733]: bootstrapDNS("derp8d.tailscale.com", "2a03:b0c0:1:d0::e08:e001") for "log.tailscale.com" error: Get "https://derp8d.tailscale.com/bootstrap-dns?q=log.tailscale.com": dial tcp [2a03:b0c0:1:d0::e08:e001]:443: connect: network is unreachable
       > peer1 # [ 3593.378688] tailscaled[733]: trying bootstrapDNS("derp2d.tailscale.com", "192.73.252.65") for "log.tailscale.com" ...
       > peer1 # [ 3593.535887] tailscaled[733]: bootstrapDNS("derp2d.tailscale.com", "192.73.252.65") for "log.tailscale.com" error: Get "https://derp2d.tailscale.com/bootstrap-dns?q=log.tailscale.com": dial tcp 192.73.252.65:443: connect: network is unreachable
       > peer1 # [ 3593.596152] tailscaled[733]: trying bootstrapDNS("derp9.tailscale.com", "2001:19f0:6401:1d9c:5400:2ff:feef:bb82") for "log.tailscale.com" ...
       > timeout reached; test terminating...
```
