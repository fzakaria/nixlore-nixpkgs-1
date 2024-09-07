From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadps4: init at 0.3.0-unstable-2024-10-13
Date: Sat, 07 Sep 2024 18:31:23 +0000
Message-ID: <340215.rc1748900634@nixpkgs.nixlore.dev>
In-Reply-To: <340215.patch.7a30e57ad207@nixpkgs.nixlore.dev>
References: <340215@nixpkgs.nixlore.dev> <340215.patch.7a30e57ad207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340215#discussion_r1748900634
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    substituteInPlace src/common/path_util.cpp \
> +      --replace-fail 'const auto user_dir = std::filesystem::current_path() / PORTABLE_DIR;' \
> +      'const auto user_dir = std::filesystem::path(getenv("HOME")) / ".config" / "shadPS4";'
> +  '';
> +
> +  configurePhase = ''
> +    cmake -B build -DCMAKE_BUILD_TYPE=DEBUG -DENABLE_QT_GUI=ON
> +  '';

```suggestion
  cmakeFlags = [
    (lib.cmakeBool "ENABLE_QT_GUI" true)
  ];

  # Still in development, help with debugging
  cmakeBuildType = "Debug";
  dontStrip = true;
```
