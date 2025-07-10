From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tab: re-enable darwin tests
Date: Thu, 10 Jul 2025 06:45:00 +0000
Message-ID: <423882.c3055859669@nixpkgs.nixlore.dev>
In-Reply-To: <423882@nixpkgs.nixlore.dev>
References: <423882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423882#issuecomment-3055859669
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, maybe I was wrong. I based my comments on the darwin community builder with which I regularly have sandbox related failures. But I just tested and it seems this actually has `sandbox=relaxed`, at least fish builds fine with it, despite the sandbox profile.

The nixpkgs-review-gha thing seems to use sandbox=true by default, but is apparently easy enough to switch.

In any case, I think for PRs like these it would make sense to test with both and explicitly check the box if it passed with `sandbox=true` or write a comment if it indeed only passes with sandbox=relaxed and not sandbox=true. I think that would make reviewing a bit easier. WDYT?

(my blocking comment is about this causing rebuilds for linux, not darwin, so this stands)
