From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: split tag into compare and reviews jobs
Date: Mon, 26 May 2025 16:53:05 +0000
Message-ID: <411160.c2910266560@nixpkgs.nixlore.dev>
In-Reply-To: <411160@nixpkgs.nixlore.dev>
References: <411160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411160#issuecomment-2910266560
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing to consider: With this, we will need to make sure not to break the interface between Eval and Reviews workflows, at least not in a way where a newer Reviews workflow can't cope with older Eval artifacts. Otherwise, we'll quickly run into failing Reviews workflows, when Eval has run before that change, and the undraft has happened after.

Although we probably don't need to keep that compatibility forever, as long as we keep support for a few weeks, we should be good. Everything that is older than that, is more than OK to get a failed job after undrafting to force a rebase and a new evaluation.
