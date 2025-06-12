From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Thu, 12 Jun 2025 10:04:41 +0000
Message-ID: <413097.c2965983697@nixpkgs.nixlore.dev>
In-Reply-To: <413097@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#issuecomment-2965983697
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the path forward depends on the **goal**. And I can't really tell what your goal is, so far. I still don't understand whether the ability to call this script as a standalone script is a goal in itself. That's because I don't see the value in that, I wouldn't know how to use it (which is the same for me for a few other maintainer scripts, I think). The only value I see is in doing this in CI. But that might be different for you.

I entirely understand when you're saying you don't have the capacity to be pulled into another rabbit hole - but that's a different problem to solve. We shouldn't merge a half-baked solution, because of that. Instead we can meet half-way, I can do the CI part for example.

For me, it's simple:
- If the goal is to have this call-able as a standalone script for maintainers, then it should be in `maintainers/scripts`. That's where maintainers look for stuff to run, it would be entirely hidden to them in `ci/eval/compare`. We can then look how we're dealing with CI later.
- But if the goal is to have this *only* in CI, then we don't need that. But, then we can also immediately change a few things about the script - for example the error handling / checking for whether the file is actually a module. Or the way we call it (doesn't need to be a standalone script anymore) etc.

If we take the 2nd path, work will ultimately become more and more about the CI-rabbithole. Feel free to stop at any point (even just now) - I can continue with the CI stuff, no problem.

(One goal is clear to me: Pinging module maintainers should not negatively affect your PhD ;) )
