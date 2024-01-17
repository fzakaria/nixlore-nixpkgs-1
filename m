From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: bump the default 11 -> 12
Date: Wed, 17 Jan 2024 02:03:24 +0000
Message-ID: <269639.rc1454349333@nixpkgs.nixlore.dev>
In-Reply-To: <269639.patch.bed725db88c8@nixpkgs.nixlore.dev>
References: <269639@nixpkgs.nixlore.dev> <269639.patch.bed725db88c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269639#discussion_r1454349333
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
> @@ -197,20 +210,64 @@ attrsets.filterAttrs (attr: _: (builtins.hasAttr attr prev)) {
> [...]
> +            rm -r "$path"
> +          done
> +        '';
> +      nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [ qt.wrapQtAppsHook ];
>        buildInputs = prevAttrs.buildInputs ++ [
> +        final.cuda_cudart.stubs
>          final.pkgs.alsa-lib
> +        # final.pkgs.boost170 # cudaPackages_11_4

do we wanna leave this comment in? i'm not sure i understand its significance?
