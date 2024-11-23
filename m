From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvtop: fix meta.platforms
Date: Sat, 23 Nov 2024 12:28:03 +0000
Message-ID: <358415.rc1855185255@nixpkgs.nixlore.dev>
In-Reply-To: <358415.patch.30b3b966c70b@nixpkgs.nixlore.dev>
References: <358415@nixpkgs.nixlore.dev> <358415.patch.30b3b966c70b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358415#discussion_r1855185255
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/build-nvtop.nix b/pkgs/tools/system/nvtop/build-nvtop.nix
> @@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://github.com/Syllo/nvtop";
>      changelog = "https://github.com/Syllo/nvtop/releases/tag/${finalAttrs.version}";
>      license = licenses.gpl3Only;
> -    platforms = lib.optional (!apple) platforms.linux ++ lib.optional apple platforms.darwin;

`lib.optional` would enclose the following content in a list.
