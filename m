From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: 1.0.0 -> 1.0.1
Date: Tue, 31 Dec 2024 21:13:37 +0000
Message-ID: <369782.rc1900268652@nixpkgs.nixlore.dev>
In-Reply-To: <369782@nixpkgs.nixlore.dev>
References: <369782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369782#discussion_r1900268652
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/linux.nix b/pkgs/by-name/gh/ghostty/linux.nix
> @@ -113,15 +105,14 @@ stdenv.mkDerivation (finalAttrs: {
>        "-Drenderer=${renderer}"
>      ]
>      ++ lib.mapAttrsToList (name: package: "-fsys=${name} --search-prefix ${lib.getLib package}") {
> -      inherit glslang;
> +      inherit fontconfig glslang;

Why is this added? Shouldn't this already be implicitly enabled by default [here](https://github.com/ghostty-org/ghostty/blob/3f7c3afaf947280bd2852626ff4599c02d9fb07e/build.zig#L300-L316) like the other deps?
