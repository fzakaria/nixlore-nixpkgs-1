From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libratbag: fix ratbagctl execution
Date: Sat, 18 May 2024 11:43:16 +0000
Message-ID: <312411.rc1605767869@nixpkgs.nixlore.dev>
In-Reply-To: <312411.patch.69ff3b14cc83@nixpkgs.nixlore.dev>
References: <312411@nixpkgs.nixlore.dev> <312411.patch.69ff3b14cc83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312411#discussion_r1605767869
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libratbag/default.nix b/pkgs/os-specific/linux/libratbag/default.nix
> @@ -14,12 +14,13 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [
> -    meson ninja pkg-config gitMinimal swig check valgrind
> +    meson ninja pkg-config gitMinimal swig check valgrind wrapGAppsHook3

For the wrapper to find `glib` typelibs, `wrapGAppsNoGuiHook` should be sufficient
