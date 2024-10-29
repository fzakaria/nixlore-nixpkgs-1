From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: add TLS ALPN challenge
Date: Tue, 29 Oct 2024 07:01:24 +0000
Message-ID: <340136.c2443363604@nixpkgs.nixlore.dev>
In-Reply-To: <340136@nixpkgs.nixlore.dev>
References: <340136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340136#issuecomment-2443363604
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering did you get a chance to test one of those options before going in on `OnSuccess`/`OnFailure`?

Yes, I tested many variations with `Exec*Post` and as I wrote in the commit messages and the PR description, my findings are that in combination with `Conflicts` these appear to be very fragile and have races: When systemd executes any `Exec*Post` just a tad earlier than the service enters finished state, it recognizes 'oh, a conflicting service has started, we have to abort the acme service immediately!' (which is very stupid). In no situation have I noticed such behavior with the `OnFailure|OnSuccess` hack. I have been using the latest variant since then and no systemd errors have appeared anymore.

I'm very perplex why systemd doesn't have a mechanism for pausing a service. This must be a common problem.
