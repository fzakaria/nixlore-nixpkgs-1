From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Fix wyoming missing network-online.target
Date: Tue, 23 Jan 2024 01:50:49 +0000
Message-ID: <282692.c1905147798@nixpkgs.nixlore.dev>
In-Reply-To: <282692@nixpkgs.nixlore.dev>
References: <282692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282692#issuecomment-1905147798
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can fix it with the command line:

```
git remote add mine https://github.com/techyporcupine/nixpkgs
git fetch mine
git switch fix-wyoming-missing-network-online.target
(rebase on top of the parent of the first commit)
git rebase -i e1aa7a3~
```

Delete the line with the merge commit, change the first one to r for reword, change the next two to f for fixup. Quit your editor. Change the commit message when it gives you an editor again.

You can then open the whole thing in `gitk` or your preferred git viewer and take a look, check it's as expected.

Then you can `git push -f mine HEAD:fix-wyoming-missing-network-online.target`

Note: I came up with this in my head, this is how I would fix it, cannot guarantee it works word for word.
