From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: handle null reviewer
Date: Tue, 17 Jun 2025 20:24:00 +0000
Message-ID: <417642.c2981731549@nixpkgs.nixlore.dev>
In-Reply-To: <417642@nixpkgs.nixlore.dev>
References: <417642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417642#issuecomment-2981731549
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replying to @wolfgangwalther's comment on the issue:

https://github.com/NixOS/nixpkgs/issues/417627#issuecomment-2981705127

> I see 3 ways to count such approvals:
> 
> * Discard them entirely (filter)
> * Treat every ghost as a different user (fallback to `{}`) 
> * Treat every ghost as the same user (fallback to `null`)
> 
> 
> I think chances are high that if two ghost approvals make it into one PR, that it was actually the same user. So I guess treating all ghosts within a single PR as the same user might be the closest to what it should have been?

I hadn't considered the middle option. I think given that it's debatable whether we want to count them at all, we probably don't want to count multiple ghost users...

You could argue that all ghost users have _converged in death_, to become a single `null` user with a single @ghost username 😂
