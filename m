From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Tue, 02 Jul 2024 14:23:40 +0000
Message-ID: <323696.c2203361861@nixpkgs.nixlore.dev>
In-Reply-To: <323696@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#issuecomment-2203361861
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it looks a bit weird because you are effectively making two derivation (which are different except for version and source.) into one. This may not be a good idea.
> 
> Good idea:
> 
>     1. Use callPackages to declare multiple packages.
> 
>     2. Just build them separately, and add a comment to remind keeping version the same
> 
>     3. Same to 2 but add assert to keep version the same. This may break r-ryantm, however

I agree in the current state it is not as discoverable / clear in the source what's going on, but I'm not sure which of those options more closely aligns to other packages that are in the same situation (see for example `lshw` vs `bitcoin` and a few others). Seems there are a few different methods.

I'm unfortunately unaware of any documentation around this practice, but would love to keep consistent and still have this maintainable without breaking r-ryantm.

Either way, if this should be a separate package declaration, I'll help if we need to keep them in sync manually without an `assert` (i.e. Option 2)
