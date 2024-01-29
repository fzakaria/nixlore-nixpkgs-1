From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: unbreak on x86_64-darwin
Date: Mon, 29 Jan 2024 15:36:40 +0000
Message-ID: <282727.rc1469779391@nixpkgs.nixlore.dev>
In-Reply-To: <282727.patch.c086ed061324@nixpkgs.nixlore.dev>
References: <282727@nixpkgs.nixlore.dev> <282727.patch.c086ed061324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282727#discussion_r1469779391
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/libcxx/default.nix b/pkgs/development/compilers/llvm/17/libcxx/default.nix
> @@ -54,6 +54,14 @@ stdenv.mkDerivation rec {
>        hash = "sha256-LNoPg1KCoP8RWxU/AzHR52f4Dww24I9BGQJedMhFxyQ=";
>        relative = "libcxx";
>      })
> +  ] ++ lib.optionals (stdenv.isDarwin && lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "10.13") [

```suggestion
  ] ++ lib.optionals (stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "10.13") [
```

should this use versionOlder instead?
