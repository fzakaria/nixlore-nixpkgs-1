From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: expose `enableCET` as overridable argument, default `permissive`
Date: Sun, 03 Mar 2024 18:13:13 +0000
Message-ID: <288052.c1975249626@nixpkgs.nixlore.dev>
In-Reply-To: <288052@nixpkgs.nixlore.dev>
References: <288052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288052#issuecomment-1975249626
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not just libs that were built on older systems, it's that we're probably going to have to disable CET on a bunch of packages that get broken by the funny stack shenanigans that CET performs (JITs maybe?). The default "hard fail" mode is probably stronger than most people are going to tolerate on a normal system.

Granted we're in a slightly better position than most distributions because at the time we're building an executable, we (mostly) know exactly what libs it's going to be linked to, so in theory we could put together some kind of mechanism that could check if any of the closure's packages have had CET disabled - but I see little point in putting such a build-time mechanism together when a runtime one is provided.

(FWIW other distributions have already started building packages with CET enabled, but I think that was probably a mistake on their part, as they've presumably not been able to test them properly until very recently and won't have been able to discover the ones that CET breaks.. suggesting there will be a lot of packages floating around in their ecosystem marked as "CET enabled" which may well break when CET mode is actually enabled)
