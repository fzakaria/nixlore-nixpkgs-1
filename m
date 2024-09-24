From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix system authentication
Date: Tue, 24 Sep 2024 19:46:32 +0000
Message-ID: <339384.c2372235028@nixpkgs.nixlore.dev>
In-Reply-To: <339384@nixpkgs.nixlore.dev>
References: <339384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339384#issuecomment-2372235028
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey by "startup app path issue", take a look at the linked issue under `#3`. The autostart entry faces a similar problem to what was fixed in the ts file.

Ah, you're right! I've never used autostart before so I never noticed.

> I'm thinking instead of replacing the return statement, create a git patch to replace the [two](https://github.com/bitwarden/clients/blob/3646214a0f8ea069fd01a982a0fdd86035c38646/apps/desktop/src/main.ts#L220-L223) [instances](https://github.com/bitwarden/clients/blob/3646214a0f8ea069fd01a982a0fdd86035c38646/apps/desktop/src/main/messaging.main.ts#L123-L125) of `app.getPath("exe")` with a string that can be substituted with the correct static path instead. I think using git to construct the patch allows us to better home in on the exact location we want to patch.

> Alternatively, I'm thinking, in this case, we could even do a find replace of all code in the repo for `app.getPath("exe")` and replace that with the static path. This would fix future uses as well.

Both approaches seem good; I'll start working on whichever one seems nicer now.

> > you have to use NixOS's environment.systemPackages

> This is probably an undesirable result, forcing people to use systemPackages now. Is there some other way to add a configuration flag in the polkit package to allow people to manually enable to action there?

I agree, but sadly not that I know of! Maybe there should be though.
