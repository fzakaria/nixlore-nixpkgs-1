From: "nakato" <nakato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/firewall: fix reverse path check failures with IPsec"
Date: Fri, 06 Sep 2024 00:02:54 +0000
Message-ID: <339393.c2332922120@nixpkgs.nixlore.dev>
In-Reply-To: <339393@nixpkgs.nixlore.dev>
References: <339393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339393#issuecomment-2332922120
X-GitHub-Login: nakato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no need to hard-code the `sed '/meta ipsec/d' -i ruleset.conf` here as `networking.nftables.preCheckRuleset` is accessible in `config` in the same way as `networking.firewall.extraReversePathFilterRules` is.
