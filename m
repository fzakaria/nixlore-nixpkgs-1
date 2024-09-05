From: "nakato" <nakato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/firewall: fix reverse path check failures with IPsec"
Date: Thu, 05 Sep 2024 22:30:57 +0000
Message-ID: <339393.c2332751205@nixpkgs.nixlore.dev>
In-Reply-To: <339393@nixpkgs.nixlore.dev>
References: <339393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339393#issuecomment-2332751205
X-GitHub-Login: nakato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm **strongly against** adding this back in as a default.  It needs to go into the ipsec configuration.

Additionally, I've been looking at adding a test to make sure firewall rules don't get broken by additions to the default behaviour, however on x86_64 common_config is very broken which indicates that other platforms are in a worse spot on that front and will silently ignore unknown options in common_config as `ignoreConfigErrors = true;`, so adding it to common_config still leaves a pretty big door for failure open.

It's a big impact for a router to lose its firewall rules, and they do not tend to be x86_64, so the nix default is such that the operator won't even notice the addition failed.   Servers are similarly bad.  Both of these are headless use-cases with varying levels of remoteness and ability to get to them to rollback boots.

Not having IPsec is valid, as valid as building our kernels with `DRM = no;` to drop all the graphics drivers.
