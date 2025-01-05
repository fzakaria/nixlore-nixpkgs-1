From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {licenses, check-meta}: add support for faircode licenses and specific license acceptance
Date: Sun, 05 Jan 2025 22:06:02 +0000
Message-ID: <370685.rc1903348082@nixpkgs.nixlore.dev>
In-Reply-To: <370685.rc1903346029@nixpkgs.nixlore.dev>
References: <370685@nixpkgs.nixlore.dev> <370685.rc1903346029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370685#discussion_r1903348082
X-GitHub-Login: rhendric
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

(Heh, the branding worked at some level or I wouldn't have thinkoed the concept in the first place!)

Okay, so there's no overlap with free licenses? If that's the case, then I have a different suggestion: make `free` default to `!faircode`, so that the API for using this becomes choosing one of:

* `{ }` -> free, not fair-code
* `{ free = false; }` -> neither free nor fair-code
* `{ faircode = true; }` -> fair-code, not free

instead of requiring `{ free = false; faircode = true; }` for the third case.
