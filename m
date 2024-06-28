From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwayland-satellite: init at 0.4
Date: Fri, 28 Jun 2024 12:49:32 +0000
Message-ID: <322396.rc1658695210@nixpkgs.nixlore.dev>
In-Reply-To: <322396.patch.d38f87d88a4f@nixpkgs.nixlore.dev>
References: <322396@nixpkgs.nixlore.dev> <322396.patch.d38f87d88a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322396#discussion_r1658695210
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwayland-satellite/package.nix b/pkgs/by-name/xw/xwayland-satellite/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  cargoHash = "sha256-nKPSkHbh73xKWNpN/OpDmLnVmA3uygs3a+ejOhwU3yA=";
> +
> +  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    clang

check `rustPlatform.bindgenHook`. If that works remove all clang usage.
