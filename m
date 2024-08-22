From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: provide debug symbols on darwin
Date: Thu, 22 Aug 2024 13:47:40 +0000
Message-ID: <327136.rc1727096580@nixpkgs.nixlore.dev>
In-Reply-To: <327136.rc1726923351@nixpkgs.nixlore.dev>
References: <327136@nixpkgs.nixlore.dev> <327136.rc1726923351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327136#discussion_r1727096580
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -97,6 +99,8 @@ assert useSysroot -> !(args.doCheck or true);
>  
>  stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "cargoLock" ]) // lib.optionalAttrs useSysroot {
>    RUSTFLAGS = "--sysroot ${sysroot} " + (args.RUSTFLAGS or "");
> +} // lib.optionalAttrs isDarwinDebug {
> +  RUSTFLAGS = "-C split-debuginfo=packed " + lib.optionalString useSysroot "--sysroot ${sysroot} " + (args.RUSTFLAGS or "");

Hmm, what's the difference / reasoning behind your suggestion? In the first, each uses a trailing space to make sure not to mess up the following string, but in yours we will get an error if `useSysroot` is false and `args.RUSTFLAGS` doesn't start with a space, right?
