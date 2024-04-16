From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c3c: add version check
Date: Tue, 16 Apr 2024 04:09:31 +0000
Message-ID: <304409.rc1566680073@nixpkgs.nixlore.dev>
In-Reply-To: <304409.patch.3760be881c18@nixpkgs.nixlore.dev>
References: <304409@nixpkgs.nixlore.dev> <304409.patch.3760be881c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304409#discussion_r1566680073
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
> @@ -3,6 +3,8 @@
>  , fetchFromGitHub
>  , cmake
>  , python3
> +, testers
> +, c3c
>  }:
>  
>  llvmPackages.stdenv.mkDerivation rec {

I believe you can say:

```
llvmPackages.stdenv.mkDerivation (package: rec {
  # snip

  passthru.tests.version = testers.testVersion {
    inherit package;
    command = "${lib.getExe package} --version";
  };
  # snip
})
```
