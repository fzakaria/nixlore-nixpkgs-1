From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnoise: init at 0-unstable-2024-09-01
Date: Wed, 26 Feb 2025 16:57:27 +0000
Message-ID: <385306.rc1971982201@nixpkgs.nixlore.dev>
In-Reply-To: <385306.patch.4ed5ef36b99a@nixpkgs.nixlore.dev>
References: <385306@nixpkgs.nixlore.dev> <385306.patch.4ed5ef36b99a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385306#discussion_r1971982201
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnoise/package.nix b/pkgs/by-name/li/libnoise/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "9ce0737b55812f7de907e86dc633724524e3a8e8";
> +    hash = "sha256-coazd4yedH69b+TOSTFV1CEzN0ezjoGyOaYR9QBhp2E=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=ON"

```suggestion
    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
```
