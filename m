From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: ignore empty `paths` derivations containing an empty file
Date: Mon, 16 Sep 2024 18:14:48 +0000
Message-ID: <325140.c2353591287@nixpkgs.nixlore.dev>
In-Reply-To: <325140@nixpkgs.nixlore.dev>
References: <325140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325140#issuecomment-2353591287
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > unintuitively
>
> I think this is where we disagree:

Yes.

> I think it's unintuitive to put a file into a builder that's supposed to operate on directories.
>
> [...]
>
> And making a distinction between whether a file is empty (you can put it in there) and non-empty (you can't) really seems like a good candidate for another Nix quirk. I mean, the difference to directories is: you can put non-empty directories in there, but you can't do the same with files.

Indeed. Maybe Nix should promote shifting the best practice from `touch $out` to `mkdir $out` to better express the intention of an "empty" derivation?

> > For reference, Nixpkgs extensively uses touch $out:
>
> Yes. What I fail to understand is why any of these are supposed to belong into a `buildEnv` invocation.

This PR aims to "simplify" potential `buildEnv` usage.

Either way, you are understandably skeptical of this proposal. Unless you expect your stance to change, feel free to close this PR. Or should we `Cc:`/ping more people in this conversation?

---

Thanks for all the insightful feedback.
