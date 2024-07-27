From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindfs: fix darwin build by disabling system binding
Date: Sat, 27 Jul 2024 13:51:09 +0000
Message-ID: <330366.rc1693961373@nixpkgs.nixlore.dev>
In-Reply-To: <330366.patch.3d54e5af5c02@nixpkgs.nixlore.dev>
References: <330366@nixpkgs.nixlore.dev> <330366.patch.3d54e5af5c02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330366#discussion_r1693961373
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bindfs/default.nix b/pkgs/tools/filesystems/bindfs/default.nix
> @@ -21,6 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = if stdenv.isDarwin then [ fuse ] else [ fuse3 ];
>  
> +  preConfigure = lib.optionalString stdenv.isDarwin ''
> +    export configureFlags="--disable-macos-fs-link"
> +  '';

```suggestion
  configureFlags = lib.optional stdenv.hostPlatform.isDarwin "--disable-macos-fs-link";
```
