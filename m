From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.advanced-scene-switcher: fix build
Date: Thu, 30 Jan 2025 23:35:41 +0000
Message-ID: <377792.rc1936450256@nixpkgs.nixlore.dev>
In-Reply-To: <377792.patch.4508c724111a@nixpkgs.nixlore.dev>
References: <377792@nixpkgs.nixlore.dev> <377792.patch.4508c724111a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377792#discussion_r1936450256
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
> @@ -86,6 +86,10 @@ stdenv.mkDerivation rec {
>      chmod -R +w $sourceRoot/deps/libremidi
>    '';
>  
> +  # PipeWire support currently disabled in libremidi dependency.
> +  # see https://github.com/NixOS/nixpkgs/pull/374469
> +  cmakeFlags = [ "-DLIBREMIDI_NO_PIPEWIRE=ON" ];

```suggestion
  cmakeFlags = [ (lib.cmakeBool "LIBREMIDI_NO_PIPEWIRE" true) ];
```
