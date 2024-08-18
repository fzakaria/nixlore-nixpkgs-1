From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luminous-ttv: init at 0.5.7
Date: Sun, 18 Aug 2024 23:51:04 +0000
Message-ID: <335481.c2295439828@nixpkgs.nixlore.dev>
In-Reply-To: <335481@nixpkgs.nixlore.dev>
References: <335481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335481#issuecomment-2295439828
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need. The easiest way to do this (without rebasing) is to reset your changes and re-commit.

Run the following:
```bash
git reset --soft HEAD~3 # This will undo the last three commits, including the original init one.
git commit -m "luminous-ttv: init at 0.5.7" -s -S # Commit all changes together.
# Use `git log` to ascertain that your commits are correct.
# Mark this PR as a draft before pushing as a final safety net.
git push --force-with-lease # Push your changes while rewriting the commit history.
# Mark your PR as ready to review if nothing exploded.
```
