From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ruby-grpc:_Only_apply_the_GCC_14_patch_if_it?= =?utf-8?q?=E2=80=99s_not_upstream?=
Date: Sat, 11 Jan 2025 10:31:14 +0000
Message-ID: <368732.rc1911961173@nixpkgs.nixlore.dev>
In-Reply-To: <368732.patch.6be56a42903e@nixpkgs.nixlore.dev>
References: <368732@nixpkgs.nixlore.dev> <368732.patch.6be56a42903e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368732#discussion_r1911961173
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -407,17 +407,17 @@ in
> [...]
> -        extraPrefix = "third_party/boringssl-with-bazel/src/";
> -        hash = "sha256-1QyQm5s55op268r72dfExNGV+UyV5Ty6boHa9DQq40U=";
> -       })
> -    ];
> +    env = lib.optionalAttrs (lib.versionOlder attrs.version "1.68.1") {
> +      NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
> +    };
> +    patches = lib.optional (lib.versionOlder attrs.version "1.65.0") (fetchpatch {

Please, prefer using `lib.optionals` instead of `optional`. It allows for adding new items later on with a minimal diff.
