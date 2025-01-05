From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {licenses, check-meta}: add support for faircode licenses and specific license acceptance
Date: Sun, 05 Jan 2025 21:51:07 +0000
Message-ID: <370685.rc1903346029@nixpkgs.nixlore.dev>
In-Reply-To: <370685.patch.b31a9261f23d@nixpkgs.nixlore.dev>
References: <370685@nixpkgs.nixlore.dev> <370685.patch.b31a9261f23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370685#discussion_r1903346029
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

Are Faircode licenses not a superset of free licenses? Why wouldn't we have `faircode ? free`, and assert that `free -> faircode` instead of asserting `!(free && faircode)`?
