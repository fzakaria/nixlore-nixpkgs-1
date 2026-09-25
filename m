From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/homepage-dashboard: add listen address option
Date: Fri, 25 Sep 2026 11:08:11 +0000
Message-ID: <415157.r5316920022@nixpkgs.nixlore.dev>
In-Reply-To: <415157@nixpkgs.nixlore.dev>
References: <415157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415157#pullrequestreview-5316920022
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

(Picked a random open PR to review)

This is a potentially significant change: anyone who assumes the dashboard will be available off of localhost is going to see that break without warning when they upgrade.

This needs at least one of (a) a gate on `system.stateVersion`, (b) an eval-time warning if the option hasn't been explicitly configured, or (c) an update in `nixos/doc/manual/release-notes`, where I'd suggest doing both (a) and (c).

I do think that defaulting to localhost is probably sensible for security reasons, so I wouldn't suggest changing that, but I do think we need to warn users about the change in behaviour.
