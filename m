From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/parsedmarc: Fix build and runtime
Date: Thu, 28 Mar 2024 18:54:10 +0000
Message-ID: <280940.c2025899998@nixpkgs.nixlore.dev>
In-Reply-To: <280940@nixpkgs.nixlore.dev>
References: <280940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280940#issuecomment-2025899998
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did bring this PR up to the current state of the module & package.
The latest update introduced `opensearch-py` new dependency which was not accounted for (but now is). The `msgraph-core` version is now pinned to `0.2.2`, thus parsedmarc is building again.

Since I would kinda like to have a working parsedmarc package and module again, I've kept the `smtp.to` patches that are a duplicate of #279068, as mentioned by @Janik-Haag.
Because those fixes on their own would not fix the broken build (and thus not fix broken deployments), I would prefer to go with this PR fixing all of breaking issues at once.

And maybe #285840 could get some fresh momentum to help get parsedmarc out of the persistent state of breakage?
