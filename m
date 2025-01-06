From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {licenses, check-meta}: add support for faircode licenses and specific license acceptance
Date: Mon, 06 Jan 2025 19:57:55 +0000
Message-ID: <370685.rc1904578733@nixpkgs.nixlore.dev>
In-Reply-To: <370685.rc1903346029@nixpkgs.nixlore.dev>
References: <370685@nixpkgs.nixlore.dev> <370685.rc1903346029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370685#discussion_r1904578733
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

Given that copyright licences can impose basically arbitrary conditions, I think you’ll find a hard time finding a more fine‐grained factoring than our existing one that doesn’t result in a combinatorial explosion (there’s strong/weak copyleft vs. permissive as additional gradations to `free`, but even those can get pretty subtle, and things like AGPL are a total mess). There’s a reason the ecosystem converged on the freedoms we call FOSS, and even there FSF/OSI/Debian/Fedora don’t always agree on the exact requirements or the interpretation of specific licences. But I’m open to seeing attempts, of course.
