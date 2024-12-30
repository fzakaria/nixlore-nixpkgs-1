From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: shrink darwin closure
Date: Mon, 30 Dec 2024 18:41:20 +0000
Message-ID: <369399.rc1899727992@nixpkgs.nixlore.dev>
In-Reply-To: <369399.patch.210c4c2a478e@nixpkgs.nixlore.dev>
References: <369399@nixpkgs.nixlore.dev> <369399.patch.210c4c2a478e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369399#discussion_r1899727992
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -112,20 +112,11 @@ rustPlatform.buildRustPackage rec {
> [...]
> -        --replace-fail 'println!("cargo:rustc-link-search=native={}", webrtc_lib.to_str().unwrap());' \
> -                       'println!("cargo:rustc-link-search=framework={}/Library/Frameworks", webrtc_dir.to_str().unwrap());'
> -    '';
> +  postPatch = ''
> +    # Dynamically link WebRTC instead of static
> +    substituteInPlace ../${pname}-${version}-vendor/webrtc-sys-*/build.rs \
> +      --replace-fail "cargo:rustc-link-lib=static=webrtc" "cargo:rustc-link-lib=dylib=webrtc"
> +  '';

```suggestion
  postPatch =
  # Dynamically link WebRTC instead of static
  ''
    substituteInPlace ../${pname}-${version}-vendor/webrtc-sys-*/build.rs \
      --replace-fail "cargo:rustc-link-lib=static=webrtc" "cargo:rustc-link-lib=dylib=webrtc"
  '';
```
It's better to keep comments outside of the strings. Like so, they can be edited without causing any rebuilds.
