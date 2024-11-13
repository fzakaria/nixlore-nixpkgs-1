From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lima`: 0.22.1 -> 1.0.1 (also fixes `vz`)
Date: Wed, 13 Nov 2024 18:57:12 +0000
Message-ID: <355729.rc1841008958@nixpkgs.nixlore.dev>
In-Reply-To: <355729.patch.9254e653c164@nixpkgs.nixlore.dev>
References: <355729@nixpkgs.nixlore.dev> <355729.patch.9254e653c164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355729#discussion_r1841008958
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
> @@ -7,29 +7,34 @@
> [...]
> -  # clean fails with read only vendor dir
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_13 ];
> +
>    postPatch = ''
>      substituteInPlace Makefile \
> -      --replace 'binaries: clean' 'binaries:' \
> -      --replace 'codesign --entitlements vz.entitlements -s -' 'codesign --force --entitlements vz.entitlements -s -'
> +      --replace-fail 'codesign -f -v --entitlements vz.entitlements -s -' 'codesign -f --entitlements vz.entitlements -s -'

Does this work properly on `aarch64-darwin`? I thought you could only do this ad‐hoc entitlements stuff on the same machine the resulting binary runs on, or something. (Could be totally wrong.)
