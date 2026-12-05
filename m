From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thrive: init at 1.6.0
Date: Sat, 05 Dec 2026 18:10:09 +0000
Message-ID: <521762.rc4812552427@nixpkgs.nixlore.dev>
In-Reply-To: <521762.rc4810495513@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev> <521762.rc4810495513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#discussion_r4812552427
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205181009.G1SvFQm0NzX00_7As8Dn85S_izIc8idDvPjtzjtSqaE@z>

> diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix
> @@ -0,0 +1,358 @@
> [...]
> +          printf '%s\n' '${revisionJSON}' > simulation_parameters/revision.json
> +
> +          # FORCE_INLINE already expands to inline on GCC and Clang.
> +          substituteInPlace src/native/core/RefCounted.hpp \
> +            --replace-fail 'FORCE_INLINE inline' 'FORCE_INLINE'
> +          substituteInPlace src/native/physics/PhysicalWorld.cpp \
> +            --replace-fail 'reinterpret_cast<decltype(STUFFED_POINTER_DATA_MASK)>(body.get())' \
> +              'reinterpret_cast<uint64_t>(body.get())'

STUFFED_POINTER_DATA_MASK is a constexpr uint64_t, having the decltype of const uint64_t

GCC raises -Wignored-qualifiers for a cast to a const type.

Upstream does warn on error so it's fatal here with GCC

I think more of these bits I'm also going to get small PRs for
