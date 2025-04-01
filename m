From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaminpar: init at 3.5.1
Date: Tue, 01 Apr 2025 18:14:15 +0000
Message-ID: <394871.rc2023458675@nixpkgs.nixlore.dev>
In-Reply-To: <394871.patch.b1b41e622519@nixpkgs.nixlore.dev>
References: <394871@nixpkgs.nixlore.dev> <394871.patch.b1b41e622519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394871#discussion_r2023458675
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaminpar/package.nix b/pkgs/by-name/ka/kaminpar/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DKAMINPAR_BUILD_DISTRIBUTED=On"
> +    "-DKAMINPAR_BUILD_WITH_MTUNE_NATIVE=Off"
> +    "-DFETCHCONTENT_FULLY_DISCONNECTED=On"
> +    "-DFETCHCONTENT_SOURCE_DIR_KASSERT=${kassert-src}"
> +    "-DFETCHCONTENT_SOURCE_DIR_KAGEN=${kagen-src}"
> +    "-DFETCHCONTENT_SOURCE_DIR_GOOGLETEST=${google-test-src}"

these should use `lib.cmakeBool` or `lib.cmakeFeature` like this:
```
(lib.cmakeBool "KAMINPAR_BUILD_DISTRIBUTED" true)
(lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_KASSERT" "${kassert-src}")
```
