From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.{nix_2_28,nix_2_26}: switch simplified meson build
Date: Mon, 07 Apr 2025 23:40:47 +0000
Message-ID: <393509.rc2032151137@nixpkgs.nixlore.dev>
In-Reply-To: <393509.patch.abd52dd8723a@nixpkgs.nixlore.dev>
References: <393509@nixpkgs.nixlore.dev> <393509.patch.abd52dd8723a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393509#discussion_r2032151137
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common-meson.nix b/pkgs/tools/package-management/nix/common-meson.nix
> @@ -0,0 +1,284 @@
> [...]
> +      libseccomp
> +    ]
> +    ++ lib.optionals withAWS [
> +      aws-sdk-cpp
> +    ]
> +    ++ lib.optional (stdenv.hostPlatform.isDarwin) [
> +      darwin.apple_sdk.libs.sandbox
> +    ];

Many of these things need to be propagated. The thing to check is whether they are a pkg-config public or pkg-config private dep. Public <=> propagated.
