From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] premake5: fix build on Darwin and aarch64 (linux & darwin)
Date: Sat, 03 May 2025 07:42:04 +0000
Message-ID: <403805.rc2072343042@nixpkgs.nixlore.dev>
In-Reply-To: <403805.patch.5471af1bc7b0@nixpkgs.nixlore.dev>
References: <403805@nixpkgs.nixlore.dev> <403805.patch.5471af1bc7b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403805#discussion_r2072343042
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/premake/5.nix b/pkgs/development/tools/misc/premake/5.nix
> @@ -19,8 +20,11 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-sNLCyIHWDW/8jIrMFCZAqtWsh4SRugqtPR4HaoW/Vzk=";
>    };
>  
> -  buildInputs =
> -    [ libuuid ]
> +  nativeBuildInputs =

The change to `nativeBuildInputs` doesn't seem right, the derivation will stop working with `strictDeps = true`
