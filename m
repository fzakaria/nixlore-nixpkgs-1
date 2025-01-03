From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: drop `darwinMinVersionHook` for macOS < 11
Date: Fri, 03 Jan 2025 23:54:50 +0000
Message-ID: <370693.rc1902242128@nixpkgs.nixlore.dev>
In-Reply-To: <370693.rc1902240393@nixpkgs.nixlore.dev>
References: <370693@nixpkgs.nixlore.dev> <370693.rc1902240393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370693#discussion_r1902242128
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix
> @@ -40,16 +38,10 @@ rustPlatform.buildRustPackage rec {
> [...]
>    ];
>  
> -  buildInputs =
> -    [
> -      fontconfig
> -      (lib.getDev openssl)
> -    ]
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [

That PR landed before https://github.com/NixOS/nixpkgs/pull/352129 hit `master` a few days ago. It shouldn’t be necessary any more (unless this actually needs functionality from the macOS 15 SDK, but I think that’s unlikely – especially if it built on `aarch64-darwin`, which has always used the same default versions that `x86_64-darwin` now uses).
