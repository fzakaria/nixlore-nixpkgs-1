From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] release-lib: build packages without `meta.platforms` on all platforms
Date: Tue, 29 Oct 2024 19:38:19 +0000
Message-ID: <351919.c2445174857@nixpkgs.nixlore.dev>
In-Reply-To: <351919@nixpkgs.nixlore.dev>
References: <351919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351919#issuecomment-2445174857
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest push should be a net addition of about ~5k Hydra jobs by setting `hydraPlatforms` for TeX Live constituent packages, after discussion in the Staging room on Matrix. Some ~2.5k of the remaining jobs are actual useful SBCL and PHP packages that aren’t getting built for `aarch64-linux` or Darwin right now, and there are other, smaller package sets that will be built on other platforms where they weren’t before. All of this is good stuff that we ought to be building on supported platforms (given our decision to `recurseIntoAttrs` them in the first place), and that probably was never intended to be restricted to `x86_64-linux`.

There will also be jobs that don’t generate new builds, as discussed above. I think it should be okay as it is now, based on the discussion, and we can set more `meta.{platforms,hydraPlatforms}` if anything turns up that looks particularly problematic. I’d prefer for someone else to merge this, after seeing ofborg results (which will inflate the count a bit by not including the *reduction* in `texlivePackages.*`).
