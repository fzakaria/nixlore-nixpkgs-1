From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pebble: 2.4.0 -> 2.6.0
Date: Fri, 02 Aug 2024 09:49:58 +0000
Message-ID: <331721.c2264999352@nixpkgs.nixlore.dev>
In-Reply-To: <331721@nixpkgs.nixlore.dev>
References: <331721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331721#issuecomment-2264999352
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't looked too deep into it but there is a function called check_issuer in the test suite that tries to read and validate the cert's subject to determine if it is still self signed or not:
https://github.com/NixOS/nixpkgs/blob/c1e944804f918e3b2e876cf490cd9c2402e1b2b4/nixos/tests/acme.nix#L479

We need to find a new mechanism for checking the issuer or otherwise checking if the cert is issued by pebble or self signed. I would go for the easiest solution you can think of. I was considering testing if the issuer was _not_ minica but that may break in the same way if minica also updates in the future.
