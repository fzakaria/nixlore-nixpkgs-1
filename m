From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Wed, 26 Feb 2025 22:40:13 +0000
Message-ID: <384099.c2686370510@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2686370510
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It sounds like we should just merge this as-is, since it benefits you and is very easy to replace later. Do you have any better suggestions for the name?

@lf- I am confused because I thought I *was* suggesting alternative which *also* allow making incremental progress, for which we have no objection:

- Whitelisting packages by making them use a new attribute for the metapackage works, and is an incremental process
- Making things that need a specific new version use `nix_x_y` works, and is an incremental process.

The intended workflow, as you say, is downstream you all *still* use the `nix = lix` overlay, to catch stragglers / 3rd party things, but over time time it is needed less and less.

The only issue I saw you raise with this was plugins... but then we agreed the *real* problem with plugins was various things enticing users from doing bad imperative plugin management for which they are likely to shoot themselves in the foot. So if we agree on that, then let's not making fixing the plugin situation a responsibility that the mechanism for swapping out Nix for Lix for be burdened with --- that's pure mission creep. Nix should fix up Nix's own messes, and do so in ways that Lix users need not think about at all.

With that resolved, I see no issues raised with the mechanisms I bulleted above.

-----

(BTW I realized the best precedent for thinking about plugins, `*ix-eval-jobs`, `hydra`, etc. is kernel modules, and `linuxPackages`. Those are DSOs if you squint, the kernel APIs are loudly and proudly unstable --- it's a perfect analogy. And the per-kernel package sets is also, of course, analogous to the mechanism we both agree should be used to deal with this stuff.)
