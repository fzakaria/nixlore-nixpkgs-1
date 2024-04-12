From: "bluskript" <bluskript@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-inspect: init at 0.1.0
Date: Fri, 12 Apr 2024 06:16:25 +0000
Message-ID: <303512.rc1562064202@nixpkgs.nixlore.dev>
In-Reply-To: <303512.rc1562018617@nixpkgs.nixlore.dev>
References: <303512@nixpkgs.nixlore.dev> <303512.rc1562018617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303512#discussion_r1562064202
X-GitHub-Login: bluskript
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-inspect/package.nix b/pkgs/by-name/ni/nix-inspect/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    sourceRoot = "source/worker";
> +
> +    nativeBuildInputs = [meson ninja pkg-config];
> +
> +    buildInputs = [
> +      boost
> +      nlohmann_json
> +      nixVersions.nix_2_19.dev

`nix-inspect` requires headers from at least nix 2.19 to work, 2.18 has a different C++ API and leads to a build failure.
