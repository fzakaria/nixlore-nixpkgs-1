From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix building with llvm
Date: Mon, 31 Mar 2025 01:11:47 +0000
Message-ID: <320432.rc2020312946@nixpkgs.nixlore.dev>
In-Reply-To: <320432.patch.2c03b1023250@nixpkgs.nixlore.dev>
References: <320432@nixpkgs.nixlore.dev> <320432.patch.2c03b1023250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320432#discussion_r2020312946
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -24,6 +24,7 @@
>  let
>    inherit (lib) optionals optional optionalString concatStringsSep;
>    inherit (darwin.apple_sdk.frameworks) Security;
> +  useLLVM = stdenv.targetPlatform.useLLVM or false;

@RossComputerGuy why is this looking at the target platform? I'm possibly missing something but as far as I can see, `useLLVM` is only used to control aspects during the build, not at runtime (these would be covered by #330037) so shouldn't it be `hostPlatform`?

example of a build that fails (when ran on a non-LLVM localSystem):

```
nix-build --arg crossSystem '{ config = "x86_64-unknown-linux-gnu"; useLLVM = true; }' -A buildPackages.rustc.unwrapped
```

(note the `buildPackages`)
