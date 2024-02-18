From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s_1_29: 1.29.0+k3s1 -> 1.29.1+k3s2
Date: Sun, 18 Feb 2024 16:55:37 +0000
Message-ID: <287792.c1951384334@nixpkgs.nixlore.dev>
In-Reply-To: <287792@nixpkgs.nixlore.dev>
References: <287792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287792#issuecomment-1951384334
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I proceeded with the merge despite our discussion during the review, mainly due to an emergent situation. Given that our disagreement wasn't significant, I deemed it appropriate to move forward with the merge.

> I'm uncertain how to respond. One might argue the contrary if I had utilized `lib.optionals` for a single item, pointing out that the additional brackets are unnecessary...

I couldn't reply earlier at this point. While I understand your perspective, I find myself unable to fully endorse it. For beginners, the use of `lib.optional` often leads to confusion, particularly with the incorrect syntax (ex: `lib.optional predicate [ item1 item2 ]`), resulting in items being doubly wrapped within two nested lists. This frequent misunderstanding adds to the complexity and is a common point of contention in reviews.

Moreover, given that the attribute `patches` is plural, it seems logical to me to employ `lib.optionals` in this context.

Additionally, there is also some relevant discussion on this topic on Discourse: [https://discourse.nixos.org/t/lib-optional-considered-harmful/7081](https://discourse.nixos.org/t/lib-optional-considered-harmful/7081).

I advocate for the use of `lib.optionals` when appropriate, even though `lib.optional` might technically suffice. This stance is based on striving for clarity and reducing common errors, especially for those new to Nix.
