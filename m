From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-calculator: init at 0-unstable-2024-09-07
Date: Wed, 23 Oct 2024 16:06:40 +0000
Message-ID: <340725.rc1813107049@nixpkgs.nixlore.dev>
In-Reply-To: <340725.patch.2418d72c8a7c@nixpkgs.nixlore.dev>
References: <340725@nixpkgs.nixlore.dev> <340725.patch.2418d72c8a7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340725#discussion_r1813107049
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-calculator/package.nix b/pkgs/by-name/co/cosmic-calculator/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    wrapProgram $out/bin/${meta.mainProgram} \
> +      --suffix XDG_DATA_DIRS : "${cosmic-icons}/share" \
> +      --prefix LD_LIBRARY_PATH : "${
> +        lib.makeLibraryPath [
> +          libxkbcommon
> +          wayland
> +        ]
> +      }"

Can't the `LD_LIBRARY_PATH` prefix wrap be replaced by `autoPatchelfHook`?
