From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrive: init at 1.6.0
Date: Sat, 05 Dec 2026 10:27:33 +0000
Message-ID: <521762.rc4810495513@nixpkgs.nixlore.dev>
In-Reply-To: <521762.patch.6fdb1ad63ad5@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev> <521762.patch.6fdb1ad63ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#discussion_r4810495513
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205102733.S7OH6nA3HmD-jGTBXr_P3f7fYVUFtyjiU3QPLq1INtA@z>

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

What's the purpose of this?
