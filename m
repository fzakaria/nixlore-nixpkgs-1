From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Chicken egg updates
Date: Mon, 16 Sep 2024 22:07:46 +0000
Message-ID: <342360.c2354113225@nixpkgs.nixlore.dev>
In-Reply-To: <342360@nixpkgs.nixlore.dev>
References: <342360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342360#issuecomment-2354113225
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did manage to rename the last commit I made, but for earlier ones, it seems there's a different approach needed, which I don't know. Seems like it needs some rebase wizardry.

Ah yeah, it's git, so there's a multitude of ways, but here's what I'd do:

`git rebase -i HEAD^^`

This will show both commits in a list, with a `pick` command next to each.  Change the first one to `edit` (or `e`) instead of pick.  Save and exit the editor.

Now it will stop after the first commit.

`git commit --amend`

This is probably what you did to edit the top commit, but now you'll be editing the one before it.  Change the message, save, exit.

`git rebase --continue`

This should finish up the rebase and you'll be ready to force-push.
