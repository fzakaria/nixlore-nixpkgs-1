From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_GitHub_Actions_eval_still_doesn=E2=80=99t_check_every_chann?= =?utf-8?q?el=E2=80=90blocking_eval_issue?=
Date: Thu, 15 May 2025 07:18:46 +0000
Message-ID: <393430.c2882816793@nixpkgs.nixlore.dev>
In-Reply-To: <393430@nixpkgs.nixlore.dev>
References: <393430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393430#issuecomment-2882816793
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I see the difference now: We're not evaluating the `tarball`, yet, which we should. This specific case broke the lib-tests, which would have been caught by the lib-tests workflow with my proposal above. But there could be other things in `tarball`, that this would not catch.

So we should improve the lib-tests workflow, but this would not solve this issue entirely, et - just one possible symptom.

That being said, I don't see the connection between #406825 and this issue, yet. Nothing in that PR says `tarball`, right? (Except your comment about future work: https://github.com/NixOS/nixpkgs/pull/406825/files#r2090167436)
