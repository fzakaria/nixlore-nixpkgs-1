From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm-backend: fix build on `x86_64-darwin`
Date: Sat, 28 Sep 2024 10:47:50 +0000
Message-ID: <344906.rc1779462860@nixpkgs.nixlore.dev>
In-Reply-To: <344906.rc1779462067@nixpkgs.nixlore.dev>
References: <344906@nixpkgs.nixlore.dev> <344906.rc1779462067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344906#discussion_r1779462860
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/osrm-backend/default.nix b/pkgs/servers/osrm-backend/default.nix
> @@ -53,13 +53,27 @@ stdenv.mkDerivation rec {
> [...]
> +      "-Wno-error=stringop-overflow"
> +      "-Wno-error=uninitialized"
> +      # Needed for GCC 13
> +      "-Wno-error=array-bounds"
> +    ]
> +    ++
> +      # error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.13 or newer
> +      (lib.optionals

It's fine to use `lib.optionals`.
