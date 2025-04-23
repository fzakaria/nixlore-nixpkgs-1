From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rustup: refactor
Date: Wed, 23 Apr 2025 11:38:22 +0000
Message-ID: <400028.c2823997603@nixpkgs.nixlore.dev>
In-Reply-To: <400028@nixpkgs.nixlore.dev>
References: <400028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400028#issuecomment-2823997603
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My tool inherently produces false-positives. Especially statically linked libraries and checkInputs are typically displayed as false-positives. `curl` is a super important component in a LOT of things. Removing it from openssl likely does not cause any measurable closure size improvement. And with these things, typically the libraries using curl optionally will fall back to an in-house implementation. I have not checked whether this is the case (will do when i have time), but intuitively i would trust the curl implementation more than some non-standard ossl in-house implementation.

I vote to keep curl in the closures unless you have a good reason to do otherwise. Feel free to add a comment in the nix code though, that can't hurt if we decide differently later. The complete removal of curl is a topic upstream, once that is resolved we can and probably should reconsider.
