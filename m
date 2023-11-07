From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages.cuda-samples: misc bumps and fixups
Date: Tue, 07 Nov 2023 20:55:17 +0000
Message-ID: <266115.c1800100207@nixpkgs.nixlore.dev>
In-Reply-To: <266115@nixpkgs.nixlore.dev>
References: <266115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266115#issuecomment-1800100207
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Better to have it absent than to throw and break evaluation in a way that can't easily be overridden.

Is it?

I think you may be right, but I'll try to argue to the opposite.

Hydra handles `broken = true` and gracefully (?) skips the broken derivation. It's kind of similar for `nixpkgs-review`. I did some ugly hacks to mimic that behaviour in https://github.com/SomeoneSerge/nixpkgs-cuda-ci. The convenient thing about it is that `broken = true` is relatively explicit and unambiguous: some human had a look at the code and decided to mark it as "don't bother trying to build this". I say "relatively", because attributes get also classified as "broken" when it's just their transitive dependencies that are explicitly marked.

Interpreting an absent attribute in the CI to me seems more tricky. Say you want to assert that a valid package set should at least attributes from a certain list, and that they should be buildable. E.g. it should have `python3Packages.torchWithCuda`, `python3Packages.jax`, and, well, `cudaPackages.cuda-samples`. Dropping the `cuda-samples` attribute  depending on the release means we need to implement extra logic in the CI that would judge whether the missing attribute is an error or not based on the cuda/nixpkgs version.

The argument maybe doesn't hold for `cuda-samples` specifically because I think it is missing for some releases anyway, but in general I'd say having a more static set of attribute paths is a good thing?
