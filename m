From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.184.10 -> 0.186.8
Date: Wed, 14 May 2025 16:15:59 +0000
Message-ID: <407051.rc2089302928@nixpkgs.nixlore.dev>
In-Reply-To: <407051.rc2089291081@nixpkgs.nixlore.dev>
References: <407051@nixpkgs.nixlore.dev> <407051.rc2089291081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407051#discussion_r2089302928
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -121,15 +121,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    postPatch =
>      # Dynamically link WebRTC instead of static
>      ''
>        substituteInPlace $cargoDepsCopy/webrtc-sys-*/build.rs \
>          --replace-fail "cargo:rustc-link-lib=static=webrtc" "cargo:rustc-link-lib=dylib=webrtc"
> +
> +      substituteInPlace $cargoDepsCopy/reqwest-0.12*/src/blocking/client.rs \
> +        --replace-fail "inner.redirect(policy)" "inner.redirect_policy(policy)"

Zed team actually just hadn't renamed a function correctly but this part of the code is feature gated so it didn't error out
