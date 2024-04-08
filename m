From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: 4.3.0 -> 4.3.1 + fix pam auth
Date: Mon, 08 Apr 2024 07:41:44 +0000
Message-ID: <296938.rc1555361819@nixpkgs.nixlore.dev>
In-Reply-To: <296938.rc1554654408@nixpkgs.nixlore.dev>
References: <296938@nixpkgs.nixlore.dev> <296938.rc1554654408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296938#discussion_r1555361819
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/irods/default.nix b/pkgs/tools/filesystems/irods/default.nix
> @@ -35,18 +35,18 @@ rec {
> [...]
>          -DCMAKE_EXE_LINKER_FLAGS=-Wl,-rpath,$out/lib
>          -DCMAKE_MODULE_LINKER_FLAGS=-Wl,-rpath,$out/lib
>          -DCMAKE_SHARED_LINKER_FLAGS=-Wl,-rpath,$out/lib
>          "
>  
> -      substituteInPlace server/auth/CMakeLists.txt --replace SETUID ""
> +      substituteInPlace server/auth/CMakeLists.txt --replace-warn SETUID ""
>      '';

- replaced the `warn` by `fail`
- let the `quiet` in place as this makes the package more robust to further updates (the replace is inside a loop and normally fails for most of the files)
