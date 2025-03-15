From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Sat, 15 Mar 2025 09:30:40 +0000
Message-ID: <386060.c2726391496@nixpkgs.nixlore.dev>
In-Reply-To: <386060@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-2726391496
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a state directory, which is currently hard coded (since we did not define `systemd.services.incus.StateDirectory`). This also means that it is only created once incusd is ran. However, this profile is also the one controlling incusd, so we have a chicken & egg problem.

On my own 24.11 machine I had incus ran with AA before without this rule (thus had the issue with not being able to create instance), so it probably had the chance to created them. This is just a guess though, since I don't know how test can run with AA enabled from beginning if this is true.

I have updated the rule to not fail when those directories are not existing.
