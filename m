From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labels: Automatically label CI changes for backport to 25.05
Date: Fri, 16 May 2025 21:29:20 +0000
Message-ID: <407703.c2887708214@nixpkgs.nixlore.dev>
In-Reply-To: <407703@nixpkgs.nixlore.dev>
References: <407703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407703#issuecomment-2887708214
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I meant is this:
- The PR targeting master is labelled with `backport release-25.05`.
- The PR is merged, the backport is created.
- CI runs on release-25.05, where I **did not change the labeler-no-sync.yml file**.
- The labeler action will label the backport PR as `backport release-24.11`.

Thus, recursive labelling. This way we only ever need to update master after branch-off. (And we need to update release-25.05 after 24.11 is EOL, so that the label removed there)
