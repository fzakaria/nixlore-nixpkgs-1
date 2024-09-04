From: "nvmd" <nvmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inputstream-adaptive: add symlink to libcdm_aarch64_loader, remove symlink for libssd_wv
Date: Wed, 04 Sep 2024 17:52:36 +0000
Message-ID: <339580.rc1744204466@nixpkgs.nixlore.dev>
In-Reply-To: <339580.patch.11c4e6b9dfe9@nixpkgs.nixlore.dev>
References: <339580@nixpkgs.nixlore.dev> <339580.patch.11c4e6b9dfe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339580#discussion_r1744204466
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix b/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix
> @@ -31,7 +31,7 @@ buildKodiBinaryAddon rec {
>    extraRuntimeDependencies = [ glib nspr nss stdenv.cc.cc.lib ];
>  
>    extraInstallPhase = let n = namespace; in ''
> -    ln -s $out/lib/addons/${n}/libssd_wv.so $out/${addonDir}/${n}/libssd_wv.so
> +    ln -s $out/lib/addons/${n}/libcdm_aarch64_loader.so $out/${addonDir}/${n}/libcdm_aarch64_loader.so

As for the harmless dangling link on non-aarch64, maybe you could use `stdenv.hostPlatform.isAarch64` check to avoid it.
