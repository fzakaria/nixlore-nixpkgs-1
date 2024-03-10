From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sophus: init at 1.22.10
Date: Sun, 10 Mar 2024 15:17:27 +0000
Message-ID: <294742.rc1518878410@nixpkgs.nixlore.dev>
In-Reply-To: <294742.patch.da353f4aa04a@nixpkgs.nixlore.dev>
References: <294742@nixpkgs.nixlore.dev> <294742.patch.da353f4aa04a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294742#discussion_r1518878410
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sophus/package.nix b/pkgs/by-name/so/sophus/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildInputs = [
> +    eigen
> +    fmt
> +  ];
> +
> +  cmakeFlags = [
> +    "-DBUILD_SOPHUS_TESTS=OFF"
> +    "-DBUILD_SOPHUS_EXAMPLES=OFF"

Minor ones:
```suggestion
    (lib.cmakeBool "BUILD_SOPHUS_TESTS" false)
    (lib.cmakeBool "BUILD_SOPHUS_EXAMPLES" false)
```
