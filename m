From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: don't evaluate packages marked as broken
Date: Fri, 23 May 2025 06:08:22 +0000
Message-ID: <409867.c2903369475@nixpkgs.nixlore.dev>
In-Reply-To: <409867@nixpkgs.nixlore.dev>
References: <409867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409867#issuecomment-2903369475
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We really can't expect packages that are marked as broken to evaluate, and _especially_ not on unsupported platforms.
> 
> But isn't that what CI currently checks?

I'm not exactly sure what you're asking, but let me expand a bit on the topic:

We have two steps: Collecting attrpaths, and then evaluating those attrpaths.

Previously, before some recent changes, we would collect attrpaths for x86_64-linux only and then run eval on the 4 systems for them. Because packages were marked broken on some systems, but not on others, we had to collect broken packages during the attrpaths collection step - they could evaluate fine on one platform.

Currently, before this PR, we collect attrpaths separately for each system - and then evaluate those for that system. At this stage, we have not adjusted the broken logic, yet - so we are collecting broken packages, but they will 100% fail evaluation during the eval step (which we then happily ignore).

With this new change, broken packages are not even collected in the attrpath step, thus leading to this added/removed logic.

Does this answer it?
