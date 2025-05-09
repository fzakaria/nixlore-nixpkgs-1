From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Fri, 09 May 2025 21:19:28 +0000
Message-ID: <361571.c2867897834@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2867897834
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed another quick fix for formatting and sorting, and another typo in the pihole-FTL manual page (`leastTime` -> `leaseTime`)

@jwiegley your second config looks fine to me, I'm not sure why you'd only get the log deleter timer service. All the other services get enabled automatically with `pihole-ftl.enable`.
My main guess is that systemd services weren't reloaded properly when you activated system. Could poke around in `/etc/systemd/system/` to see if you find the expected `pihole-ftl` and `pihole-ftl-setup` services? Otherwise maybe inspect the NixOS config, eg. `nix eval .#nixosConfigurations.vulcan.config.systemd.services.pihole-ftl`
