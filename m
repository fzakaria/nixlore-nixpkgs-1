From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lima`: 0.22.1 -> 1.0.1 (also fixes `vz`)
Date: Wed, 13 Nov 2024 20:42:23 +0000
Message-ID: <355729.rc1841134111@nixpkgs.nixlore.dev>
In-Reply-To: <355729.rc1841008958@nixpkgs.nixlore.dev>
References: <355729@nixpkgs.nixlore.dev> <355729.rc1841008958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355729#discussion_r1841134111
X-GitHub-Login: booxter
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

I am not sure what "works" means here. @emilazy could you please elaborate? I can use the tool to start VMs, but build the derivation on this same machine where I run it, so perhaps I miss something. How do I check if it works? (Note that this `--replace` was present before the bump.)
