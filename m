From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {licenses, check-meta}: add support for faircode licenses and specific license acceptance
Date: Sun, 05 Jan 2025 22:16:50 +0000
Message-ID: <370685.rc1903349581@nixpkgs.nixlore.dev>
In-Reply-To: <370685.rc1903346029@nixpkgs.nixlore.dev>
References: <370685@nixpkgs.nixlore.dev> <370685.rc1903346029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370685#discussion_r1903349581
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -2,25 +2,41 @@
> [...]
> +      # Most of our licenses are Free, explicitly declare unfree additions as such!
> +      free ? true,
> +      deprecated ? false,
> +      spdxId ? null,
> +      url ? null,
> +      fullName ? null,
> +      redistributable ? free,
> +      faircode ? false,

Honestly, that makes me even more uncomfortable, because it’s implicitly encoding the marketing of “actually, this specific subset of non‐FOSS licences isn’t *really* non‐FOSS”. (Edit: I guess I misread your comment :) Since `faircode` would still imply `!free`, that seems fine to me if we choose to encode this at all.)

Mostly I just don’t think you can usefully make decisions about software based solely on whether the licence is “fair‐code”; you can generally assume a basic set of freedoms you can exercise with FOSS licences, though even there the requirements of licences like the AGPL may be very surprising. Other categories aren’t sufficiently well‐defined that you can make decisions without examining the details of individual licences. Like, being able to make and share modifications is one thing, but usually the basic things you care about are: can I run it, and can I redistribute it. In the case of “fair‐code” licences, the answer to the former is “maybe“, making them more dangerous to deploy than many licences that forbid modifications!

I think adding `allowUnfreeLicensePredicate` is a reasonable idea, but if someone wants to add fair‐code licences to it they can just list the six licences from the site without us getting into the weeds of whether this is a concept worth considering.
