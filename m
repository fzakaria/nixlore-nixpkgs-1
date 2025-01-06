From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {licenses, check-meta}: add support for faircode licenses and specific license acceptance
Date: Mon, 06 Jan 2025 18:46:20 +0000
Message-ID: <370685.rc1904511430@nixpkgs.nixlore.dev>
In-Reply-To: <370685.rc1903346029@nixpkgs.nixlore.dev>
References: <370685@nixpkgs.nixlore.dev> <370685.rc1903346029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370685#discussion_r1904511430
X-GitHub-Login: Pandapip1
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

> Mostly I just don’t think you can usefully make decisions about software based solely on whether the licence is “fair‐code”; you can generally assume a basic set of freedoms you can exercise with FOSS licences, though even there the requirements of licences like the AGPL may be very surprising.

That's the point with faircode too; you can _still_ assume a basic set of freedoms (non-commercial use, source availability, and limited right to fork). A large chunk of users of nix packages aren't using software commercially, so this seems a useful criteria. And a large chunk of users _are_ using the software commercially, which is why this is still unfree software that can't be installed by default.

How about this: individual parameters for each of the following rights:

- Non-commercial use
- Commercial use
- Source available
- Right to fork and make modifications

I'll cherry-pick e7e69668d95ab151dedc3a8fce1e99fe74c25907 into its own PR.
