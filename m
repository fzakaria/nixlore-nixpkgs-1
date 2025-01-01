From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_14: fix build
Date: Wed, 01 Jan 2025 21:12:51 +0000
Message-ID: <368091.c2567148001@nixpkgs.nixlore.dev>
In-Reply-To: <368091@nixpkgs.nixlore.dev>
References: <368091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368091#issuecomment-2567148001
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the issue: if an output is already registered (man output here, not entirely sure why yet), Nix removes the otuput from the list of outputs that need reference checks. That's reasonable, but this exact list is also used to check if an output has references to another output (lib -> man).

This also explains why @kirillrdy ran into this issue after a succeeding build I think: the first time the `man` output wasn't registered and thus this code-path was never reached.

I'll try to come up with a patch for Lix. I guess it should be relatively simple to port to CppNix then, this part doesn't seem to have too many Lix-specific changes.

If my theory is correct, this patch is also not helping: it simply works now because `man` with this patch isn't registered. But I'll try to verify this. I'm not sure how to move forward though. Best idea I have is backport aggressively and drop support for broken Nix versions. Somehow our recent interactions always converge to increasing nixpkgs' minver @wolfgangwalther ;-)
