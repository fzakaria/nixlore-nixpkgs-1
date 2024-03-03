From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: init at 469d
Date: Sun, 03 Mar 2024 07:12:47 +0000
Message-ID: <292888.rc1510200874@nixpkgs.nixlore.dev>
In-Reply-To: <292888.rc1510160392@nixpkgs.nixlore.dev>
References: <292888@nixpkgs.nixlore.dev> <292888.rc1510160392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292888#discussion_r1510200874
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +      wxGTK32
> +    ];
> +
> +    nativeBuildInputs = [
> +      autoPatchelfHook
> +      makeWrapper
> +    ];
> +

@Atemu ,

This sub-derivation contains the `OldUnreal` patch which contains a bunch of native executables that need to be patched. The `autoPatchelfHook` applies most of the changes necessary, which require the three `buildInputs`.

```
setting RPATH to: /nix/store/2biv1588jnsdapx2ad8cb0hzyxr172y4-ut1999-oldunreal-patch/System64
auto-patchelf: 7 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libwx_gtk3u_core-3.2.so.0 wanted by /nix/store/2biv1588jnsdapx2ad8cb0hzyxr172y4-ut1999-oldunreal-patch/System64/wx-ut-bin-amd64
error: auto-patchelf could not satisfy dependency libwx_baseu-3.2.so.0 wanted by /nix/store/2biv1588jnsdapx2ad8cb0hzyxr172y4-ut1999-oldunreal-patch/System64/wx-ut-bin-amd64
error: auto-patchelf could not satisfy dependency libstdc++.so.6 wanted by /nix/store/2biv1588jnsdapx2ad8cb0hzyxr172y4-ut1999-oldunreal-patch/System64/libfmod.so.13
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/2biv1588jnsdapx2ad8cb0hzyxr172y4-ut1999-oldunreal-patch/System64/libfmod.so.13
error: auto-patchelf could not satisfy dependency libatomic.so.1 wanted by /nix/store/2biv1588jnsdapx2ad8cb0hzyxr172y4-ut1999-oldunreal-patch/System64/libopenal.so.1
error: auto-patchelf could not satisfy dependency libstdc++.so.6 wanted by /nix/store/2biv1588jnsdapx2ad8cb0hzyxr172y4-ut1999-oldunreal-patch/System64/libopenal.so.1
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/2biv1588jnsdapx2ad8cb0hzyxr172y4-ut1999-oldunreal-patch/System64/libopenal.so.1
```
