From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thrive: init at 1.6.0
Date: Sat, 05 Dec 2026 16:33:18 +0000
Message-ID: <521762.rc4812023414@nixpkgs.nixlore.dev>
In-Reply-To: <521762.rc4810494798@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev> <521762.rc4810494798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#discussion_r4812023414
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205163318.I4kYf_d8hIGVmohLgHOjbxNaLPXyx9XPCwplSzA8snQ@z>

> diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix
> @@ -0,0 +1,358 @@
> [...]
> +
> +          # Simulate Git
> +          mkdir --parents simulation_parameters
> +          printf '%s\n' '${revisionJSON}' > simulation_parameters/revision.json
> +
> +          # FORCE_INLINE already expands to inline on GCC and Clang.
> +          substituteInPlace src/native/core/RefCounted.hpp \
> +            --replace-fail 'FORCE_INLINE inline' 'FORCE_INLINE'

this and the other one i will approach publishing give me a bit
