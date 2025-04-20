From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-resolved: add RFC6762 (MuilticastDNS) support
Date: Sun, 20 Apr 2025 09:06:17 +0000
Message-ID: <399101.c2817075530@nixpkgs.nixlore.dev>
In-Reply-To: <399101@nixpkgs.nixlore.dev>
References: <399101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399101#issuecomment-2817075530
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What you suggest is using extraConfig string constructs - the opposite of RFC42.

This is not what I'm suggesting at all. What I'm suggesting is that we should not make the problem worse by adding more options like this. And I'm suggesting that moving to RFC42 is the only next step worth taking.

And I think you're overcomplicating the move to an RFC42 style. To be clear, I'm only talking about the `resolved.conf` here. I only mentioned the `networkd` configs as an example of what to avoid; I didn't mean that this PR should tackle improving all the `networkd` stuff. The `resolved.conf` configuration can be moved to freeform options independently and pretty easily.

> But RFC42 compliance wont be archived without a bad api/configuration break.

This isn't true. You can make a new freeform option and use `mkRenamedOptionModule` to remain compatible with the old options. There are plenty of examples of this already.

> And I expect some resistance and years of discussions without progress on the core issue.

Why? A lot of nixos modules have moved to freeform options with basically no friction. There shouldn't be any significant debate over the design of freeform options and the transformation is relatively easy. I think this could get knocked out pretty quickly for `resolved.conf`.

---

*(And for what it's worth, the `networkd` stuff is already surprisingly close to RFC42. The problem is primarily all the eval-time type checking for every single option; to preserve the config validation we would need to get an upstream systemd tool that validates the resulting config files so we can just do that at build time with systemd as the single source of truth rather than duplicating the source of truth at eval time. But like I said this has nothing to do with making resolved freeform)*
