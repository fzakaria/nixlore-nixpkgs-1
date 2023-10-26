From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-runner: workspace doesn't persist between reboots/service restarts
Date: Thu, 26 Oct 2023 16:23:32 +0000
Message-ID: <263623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263623
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit an issue today where `tar` wasn't working? I wondered if it had something to do with a new generation I'd deployed or something. I restarted the `github-runner-...` service which seems to have unstuck it... but...

I noticed that it's taking forever to do it's early git steps, which of course is because one of the things it does is clone nixpkgs. Which, it shouldn't need to do, since it was there previously.

However, I think it's putting the actions workspace under `/run/github-runner/....` and it's getting cleaned up on reboots and service restarts.

This seems... over-zealous to me. Is this intentional or a bug?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263623
