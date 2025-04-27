From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wesnoth: fix darwin and LLVM 19 compatibility
Date: Sun, 27 Apr 2025 12:52:06 +0000
Message-ID: <381227.c2833444481@nixpkgs.nixlore.dev>
In-Reply-To: <381227@nixpkgs.nixlore.dev>
References: <381227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381227#issuecomment-2833444481
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m a little worried about the patch that upstream presumably wouldn’t accept. Can we do something that doesn’t pull in another dependency?

The additional dependency has been removed as upstream now automatically uses either `std::span` (for C++20), `boost::span` (for boost >= 1.78) or a vendored fallback (not relevant for us as we provide boost 1.86 to wesnoth). And before you ask... yeah, I could've used `boost::span` in my original patch instead of gsl-lite but wasn't aware that boost ships an implementation of span now.

When 1.20 is out, the patches can be removed entirely as upstream's 1.19 branch already includes all required fixes.
