From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wesnoth: fix darwin and LLVM 19 compatibility
Date: Thu, 13 Feb 2025 09:44:02 +0000
Message-ID: <381227.c2656044276@nixpkgs.nixlore.dev>
In-Reply-To: <381227@nixpkgs.nixlore.dev>
References: <381227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381227#issuecomment-2656044276
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m a little worried about the patch that upstream presumably wouldn’t accept. Can we do something that doesn’t pull in another dependency?

The upstream solution would be adopting C++20 imho, which is a bit beyond the scope of this PR. The only other alternative I see would be to vendor an even more lightweight implementation of span than gsl-lite, e.g. https://github.com/martinmoene/span-lite (which is also packaged in nixpkgs already), but I'm generally more confident in using gsl-lite as it's more widely used and more actively maintained.

Upstreaming this fix could use my changes as a starting point, but replacing gsl-lite with C++20's std::span and then going from there to fix all other incompatibilities with C++20.
