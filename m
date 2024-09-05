From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/firewall: fix reverse path check failures with IPsec"
Date: Thu, 05 Sep 2024 18:46:32 +0000
Message-ID: <339393.c2332414975@nixpkgs.nixlore.dev>
In-Reply-To: <339393@nixpkgs.nixlore.dev>
References: <339393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339393#issuecomment-2332414975
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary solution until a better one is found the rule could be added via [networking.firewall.extraReversePathFilterRules](https://search.nixos.org/options?channel=24.05&size=50&sort=relevance&type=packages&query=extraReversePathFilterRules) by the affected users.

Since this will fail validation we can keep the part `sed '/meta ipsec/d' -i ruleset.conf` in validation script to enable this to work (or figure out a way to make validation work for this with some magic)

Until we find the right condition to match against in kernel config or other place.

Is this okay?
