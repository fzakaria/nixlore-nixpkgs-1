From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Thu, 03 Jul 2025 09:00:10 +0000
Message-ID: <411958.c3031464449@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3031464449
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But there are very realistic use-cases without NixOS, too: Most importantly using the new version in CI to test your own stuff against the new version well in advance

Sure, my but (IIRC) my point was mostly about not prohibiting module usage.

> We should not be part of the problem, but part of the solution. Especially as a package repository, where downstream projects depend on us for CI, development environments and dependency management. If anyone uses nixpkgs for that, they are essentially forced to roll their own in a complicated manner - or just wait out until the version has been released.

I think I agree. We're kind of in a special position with nixpkgs I guess.
That being said, I have less reservations about another thing to recurse into now that my old approach to providing JIT is finally gone and we cut the amount of package-sets down in half.

I think it's fair to do this for the beta releases, but not for anything else such as a recent git state (if that's even usable at all): if people want to tinker with that, they should use the builder (and that brings me to the conclusion we've had before: we should still expose the builders -- not in this PR of course).

> Edit: As a compromise, there could be a NixOS eval warning when using the beta version in the module. This should be visible enough.

I agree about the warning as a compromise.

Considering that `package = pkgs.postgresql_18` must happen explicitly, it's reasonable to expect people to check what they're using there.
