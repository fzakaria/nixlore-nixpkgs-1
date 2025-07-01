From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: a few fixes
Date: Tue, 01 Jul 2025 09:19:57 +0000
Message-ID: <420455.c3022911482@nixpkgs.nixlore.dev>
In-Reply-To: <420455@nixpkgs.nixlore.dev>
References: <420455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420455#issuecomment-3022911482
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also it tries to fix [random failures of the scheduled labels job](https://github.com/NixOS/nixpkgs/actions/workflows/labels.yml?query=event%3Aschedule%20is%3Afailure). Those happen a few times each day and each of them fails with a single HttpError of different sorts. I'm hoping that those would be caught by actions/github-script's `retries` option - and would work when retrying.

Those errors have appeared much less frequently now, so the retry certainly helps. After a few days without, got another one lately in https://github.com/NixOS/nixpkgs/actions/runs/15979811066/job/45071340693. Same thing, so not sure whether we can actually do something about it. We might increase the number of retries a bit more - since they are using exponential backoff, this might still make a difference. But first, I will observe some more, how often this comes up.
