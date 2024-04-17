From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lib: fix restart/reloadTriggers when passing paths
Date: Wed, 17 Apr 2024 17:05:58 +0000
Message-ID: <298983.c2061785686@nixpkgs.nixlore.dev>
In-Reply-To: <298983@nixpkgs.nixlore.dev>
References: <298983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298983#issuecomment-2061785686
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in agreement with @flokli. I think the suggestions are simple and are improvements. I don't think this PR is in need of any further review. That said, I don't think it matters much.

But I *do* take issue with the "always trigger" wording. No, it does not always trigger. You call it "default behavior" when switching to an already active generation does absolutely nothing but that doesn't really make sense to me. That's not "default behavior". That is emergent behavior from the fundamentals of how `switch-to-configuration` works, which does *not* identify whether the generations are the same. "Default behavior" implies it's something that happens all the time unless you configure it otherwise, and that's not how I would describe this concern. It does *not* always trigger, because there are cases where you can `nixos-rebuild` and it will not trigger; whether you're activating the same generation or not is irrelevant to understanding what `switch-to-configuration` will do.
