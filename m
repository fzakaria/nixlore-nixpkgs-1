From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package sm64coopdx
Date: Tue, 24 Sep 2024 23:01:16 +0000
Message-ID: <344305.rc1774190080@nixpkgs.nixlore.dev>
In-Reply-To: <344305.patch.6ddf796d4c6a@nixpkgs.nixlore.dev>
References: <344305@nixpkgs.nixlore.dev> <344305.patch.6ddf796d4c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344305#discussion_r1774190080
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/sm64coopdx/package.nix b/pkgs/by-name/sm/sm64coopdx/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    destination = "/include/libc.h";
> +  };
> +  baserom = sm64baserom.override {
> +    region = "us";
> +    showRegionMessage = false;
> +  };
> +  pname = "sm64coopdx";
> +  version = "1.0.3";

unless there's some benefit in being generic, it's easier to read the package if you just inline `sm64coopdx` instead of making it variable.

for `version`, you can either change `stdenv.mkDerivation { ... }` to `stdenv.mkDerivation (finalAttrs: { version = "1.0.3"; ... })` and refer to `finalAttrs.version`, or use `stdenv.mkDerivation rec { version = "1.0.3"; ... }`.
