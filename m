From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.05] pnpm.fetchDeps: ensure consistent permissions, add versioning
Date: Wed, 23 Jul 2025 16:07:01 +0000
Message-ID: <425419.c3109260140@nixpkgs.nixlore.dev>
In-Reply-To: <425419@nixpkgs.nixlore.dev>
References: <425419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425419#issuecomment-3109260140
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have made sure to cover all files by reapplying the cherry-picks, and confirming using the following ripgreps for each commit respectively:

```console
$ git cherry-pick -x 09a31a6397a080b637a984a2baa81cc83d41f140

(resolve conflicts manually)

$ rg 'fetcherVersion' $(rg 'pnpm.*fetchDeps' -l) --files-without-match

(add missing ones)

$ git cherry-pick --continue

$ git cherry-pick -x a8c9a2aa3e2a3fe0762b4b08b12b0f398b2d57b5

(resolve conflicts manually)

$ rg -U 'fetcherVersion.*\n.*hash' --files-without-match (rg 'pnpm.*fetchDeps' -l)

(fixup missing ones)

$ git cherry-pick --continue
```
