From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP sparkle: init at 2.6.4
Date: Sun, 19 Jan 2025 07:53:24 +0000
Message-ID: <374790.rc1921493342@nixpkgs.nixlore.dev>
In-Reply-To: <374790.rc1921285787@nixpkgs.nixlore.dev>
References: <374790@nixpkgs.nixlore.dev> <374790.rc1921285787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374790#discussion_r1921493342
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparkle/package.nix b/pkgs/by-name/sp/sparkle/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "sparkle";
> +  version = "2.6.4";
> +
> +  src = fetchurl {
> +    url = "https://github.com/sparkle-project/Sparkle/releases/download/${finalAttrs.version}/Sparkle-${finalAttrs.version}.tar.xz";
> +    hash = "sha256-UGEqBgOKvJMfFgEdeQO4Mmo2LBB02rzLcYQEzo5YXws=";
> +  };

Because I am fetching the prebuilt binary from GH releases instead of building from source. I unfortunately couldn't get `xcodebuild` and `xcbuildHook` to work (`xcbuild` just segfaults, and I don't know a way to get normal `xcodebuild` in the sandbox 😕).
