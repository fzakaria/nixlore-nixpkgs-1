From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Wed, 04 Dec 2024 20:55:55 +0000
Message-ID: <341598.c2518542512@nixpkgs.nixlore.dev>
In-Reply-To: <341598@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#issuecomment-2518542512
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've figured out the CI error (this is a recent change), here's what needs to be done:

1. Rebase and fix conflicts
2. Update the `nixos/doc/manual/redirects.json` using these commands:
```bash
nix-shell nixos/doc/manual/shell.nix
redirects add-content module-services-crab-hole-configuration index.html
redirects add-content module-services-crab-hole-https index.html
redirects add-content module-services-crab-hole-udp index.html
redirects add-content module-services-crab-hole-dnssec index.html
redirects add-content module-services-crab-hole-quic index.html
redirects add-content module-services-crab-hole index.html
redirects add-content module-services-crab-hole-troubleshooting index.html
redirects add-content module-services-crab-hole-tls index.html
redirects add-content module-services-crab-hole-downstream index.html
redirects add-content module-services-crab-hole-api index.html
redirects add-content module-services-crab-hole-invalid-config index.html
redirects add-content module-services-crab-hole-permission-error index.html
redirects add-content module-services-crab-hole-upstream-options index.html
exit
```
3. Check that the manual is building now: `NIX_PATH=nixpkgs=$(pwd) nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux`
4. Amend the changes

Right now it's the only thing preventing me from merging this PR (I finally have permissions for this, yay!)
