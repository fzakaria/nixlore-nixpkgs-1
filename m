From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitebrowser: Fix build for macOS
Date: Wed, 04 Sep 2024 12:40:30 +0000
Message-ID: <339218.rc1743711693@nixpkgs.nixlore.dev>
In-Reply-To: <339218.patch.8eb4a0d304ca@nixpkgs.nixlore.dev>
References: <339218@nixpkgs.nixlore.dev> <339218.patch.8eb4a0d304ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339218#discussion_r1743711693
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlitebrowser/default.nix b/pkgs/development/tools/database/sqlitebrowser/default.nix
> @@ -1,30 +1,35 @@
> [...]
> +  buildInputs = [ qtbase sqlcipher ] ++ lib.optional stdenv.isDarwin qtmacextras;
>  
> -  nativeBuildInputs = [ cmake qttools wrapGAppsHook3 ];
> +  nativeBuildInputs = [ cmake qttools wrapQtAppsHook ];
>  
>    cmakeFlags = [
>      "-Dsqlcipher=1"
> +    "-DENABLE_TESTING=1"

Please change this to:
```nix
(lib.cmakeBool "ENABLE_TESTING" (finalAttrs.doCheck or false))
```

Presumably `sqlcipher` also works with `cmakeBool`.
