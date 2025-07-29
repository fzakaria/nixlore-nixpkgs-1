From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_alsa-ucm-conf:_1.2.15.1_=E2=86=92_1.2.15.3-unst?= =?utf-8?q?able-2026-01-29;_validate_in_alsa-lib?=
Date: Tue, 29 Jul 2025 20:13:16 +0000
Message-ID: <392058.c3133912003@nixpkgs.nixlore.dev>
In-Reply-To: <392058@nixpkgs.nixlore.dev>
References: <392058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392058#issuecomment-3133912003
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I got a little curious about the `nhlt-dmic-info`. It is a small binary that can be compiled without any dependency, even on `alsa-lib`. So another way could be to split `nhlt-dmic-info` out from the `alsa-utils` package. It is quite possible that it is never used outside of `alsa-ucm-conf`.
> 
> But this is really out of the scope of this PR.

That’s an interesting idea. Maybe this warrants a follow‐up PR.

I wonder if anyone has ever run into a microphone issue because of `nhlt-dmic-info` not being in the search path.

> The `sed` expressions in the final `postPatch` are still easy to understand.
> 
> And when I noticed the usage of `finalAttrs.executablePkgs`, I made sense of why you had written the nix expression as it is.

The idea was to make it easy to extend through `overrideAttrs`, which a `let` binding would have prevented.

My first approach used an attribute set to map executable names to packages and although this prevents duplicate assignments I felt that it is less ergonomic. And it makes merging sed expressions a bit harder.

I also considered using `exportReferencesGraph` to fully automate the path mapping, but I felt that it might be overly complex and leave too little control over the substitutions.
