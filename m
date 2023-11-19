From: "jeschmidt" <jeschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable option for TLS-ALPN-01 challenge instead of DNS or HTTP in ACME
Date: Sun, 19 Nov 2023 19:02:49 +0000
Message-ID: <268554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268554
X-GitHub-Login: jeschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Similar to #99331 I cannot use the standard HTTP or DNS challenges due to ISP limitations.  However, TLS-ALPN-01 works perfectly (on port 443).  Currently I run lego manually but I'd REALLY like to use the built-in nixos renewal automation.  I actually forked nixpkgs back in 2020 and added the option to configuration.nix and it worked great.  I was going to run the tests and submit a PR but all of my nixos systems are virtual machines and the test infrastructure required virtualization (VM inside VM) so I couldn't run them.  Since then, the configuration has changed significantly.  I'm wondering if anyone wants to take a look at the simple change I made and port it into the current implementation?


### Steps to reproduce
Have a look at what I did here: 
https://github.com/NixOS/nixpkgs/compare/master...jeschmidt:nixpkgs:master
It's pretty simple, just need to get --tls and --tls.port options onto the lego command line instead of --http or --dns.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.49, NixOS, 23.11 (Tapir), 23.11pre520855.3e52e76b70d5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - channels(jschmidt): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268554
