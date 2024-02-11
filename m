From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: capture the switch output to the journal
Date: Sun, 11 Feb 2024 19:38:12 +0000
Message-ID: <287968.c1937848448@nixpkgs.nixlore.dev>
In-Reply-To: <287968@nixpkgs.nixlore.dev>
References: <287968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287968#issuecomment-1937848448
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like the idea in general, but I feel like there should be an opt-out. Maybe an option given to nixos-rebuild? Also, does this mean that I cannot use my nixos-rebuild to switch to a system that was built prior to this change? It doesn't look like there are checks in place for whether that script exists. `nixos-rebuild --rollback switch` would just fail.

Nope this is totally safe against that. It's not the cleanest but if you look at the code for the systemd-run stuff directly adjacent to my change in nixos-rebuild, it will automatically opt out if a self-test fails. This isn't perfectly clean because it conflates this stuff not working and systemd-run not working but either way, it will just work(tm), albeit without the systemd-run protection for such cross version executions.
