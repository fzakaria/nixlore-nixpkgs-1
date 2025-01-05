From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {licenses, check-meta}: add support for faircode licenses and specific license acceptance
Date: Sun, 05 Jan 2025 21:58:51 +0000
Message-ID: <370685.rc1903347069@nixpkgs.nixlore.dev>
In-Reply-To: <370685.rc1903346029@nixpkgs.nixlore.dev>
References: <370685@nixpkgs.nixlore.dev> <370685.rc1903346029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370685#discussion_r1903347069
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

No, [“fair‐code”](https://faircode.io) is basically FOSSwashing; it’s a brand for a group of non‐FOSS shared source licences that allow modifications but come with various use restrictions. (Your question implies the branding worked!)

I don’t think we’d ever have a reason to consider these differently to any other `unfreeRedistributable` licence for NixOS packaging and infrastructure, so I’m personally against encoding this vague marketing distinction in our schema; deciding which licences count as FOSS is already difficult enough in many cases. However, the more general mechanism to allow unfree packages based on their licence seems like a good idea.

Edit: Ah, this reply was based on your comment before you edited it. I think no, because the site specifically lists “is commercially restricted by its authors” as one of its vague criteria.
