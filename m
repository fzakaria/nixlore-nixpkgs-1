From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: provide debug symbols on darwin
Date: Thu, 22 Aug 2024 13:56:18 +0000
Message-ID: <327136.rc1727112334@nixpkgs.nixlore.dev>
In-Reply-To: <327136.rc1726923351@nixpkgs.nixlore.dev>
References: <327136@nixpkgs.nixlore.dev> <327136.rc1726923351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327136#discussion_r1727112334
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

As a matter of fact, this change makes my test case fail: https://github.com/n8henrie/nix-rust-debug-info

It fails because I've set `RUSTFLAGS = "-Cpanic=abort ";`: https://github.com/n8henrie/nix-rust-debug-info/blob/c1bef6c8aec1495b213205e49a788ed0c02bb1eb/default.nix#L19

which results in https://github.com/n8henrie/nix-rust-debug-info/actions/runs/10509248391/job/29114981376#step:5:3002

```
error: incorrect value `packed-Cpanic=abort` for codegen option `split-debuginfo` - one of supported split-debuginfo modes (`off`, `packed`, or `unpacked`) was expected
```

It seems to me like leaving a trailing space on all of these (so that user provided values don't get clobbered) was the right way to go, but I suppose something like this might be an (uglier) alternative?

```
lib.concatStringSep " " [ "-C split-debuginfo=packed" ] ++
    lib.optionals useSysroot ["--sysroot ${sysroot}"] ++
    [args.RUSTFLAGS or ""];
```
