From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Fri, 29 Aug 2025 19:30:02 +0000
Message-ID: <425040.c3238020977@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3238020977
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have now implemented the [stub template](https://github.com/NixOS/nixpkgs/issues/new?template=10_package_request.yml) which encourages contributors to create PRs instead. If they instead create that issue, it will look like #438349 and be closed automatically. We can also use the `4.workflow: auto-close` label to add it to issues, which will then be auto-closed *with this same message*. This only happens when they *also* have the `0.kind: packaging request` label, because the message is specific to that.

Before we start randomly adding this label, I'd like to discuss the next step: We have previously closed all package requests with "no comments AND no reactions AND stale". I will now close the same issues that are not stale yet (~50).

I would then like to propose to close all remaining "no comments" as well, aka including those *with* reactions.

We have two ways of doing that:
- Do it with the exact same message that we have right now.
- Add some logic into the CI created message to *ping everyone who had upvoted the issue* as well.

The idea would be that these people, who had upvoted, could be candidates to step up and package it. At the same time, they would not be subscribed by upvoting alone. So make sure the message reaches them as well, we ping them.

I guess a counter argument could be: Well, they could have subscribed to the issue while upvoting it as well, if they cared enough. By *just* upvoting, they probably don't care *enough* anyway.

Opinions? Should we add the pings or not?
