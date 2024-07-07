From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sun, 07 Jul 2024 12:49:02 +0000
Message-ID: <294504.c2212439133@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2212439133
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The only way I found to achieve both is to just empty the pg_config view with a patch entirely. It will just return nothing now. That's not too bad, because 90% of it's contents would be nuked path references anyway, so quite useless. This feels like a cleaner approach overall: We can't provide a useful pg_config view, so let's not provide any output at all.

This sounds reasonable, at least I’m not aware of any pg_config view use cases.

Haven’t checked whether fixup commit https://github.com/NixOS/nixpkgs/commit/02e2ecd481ef03727ba4c105147627cd137227d3 still retains `$NIX_CC` and `$NIX_BINTOOLS` references when CC, CXX, LD and other variables are set to an absolute path (see PR #314920 that I’ve been working on for some time).
