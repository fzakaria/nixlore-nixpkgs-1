From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_testing: enable Rust by default if available
Date: Sat, 12 Oct 2024 09:08:07 +0000
Message-ID: <345980.rc1797639016@nixpkgs.nixlore.dev>
In-Reply-To: <345980.rc1794316829@nixpkgs.nixlore.dev>
References: <345980@nixpkgs.nixlore.dev> <345980.rc1794316829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345980#discussion_r1797639016
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -108,6 +108,7 @@ let
>  
>    commonStructuredConfig = import ./common-config.nix {
>      inherit lib stdenv version;
> +    rustAvailable = lib.meta.availableOn stdenv.hostPlatform rustc;

@alyssais pushed a new change that addresses your comments, thanks a lot! Since most of the code in there is from you anyways I added you as co-author.

---

One question though: if we cross-compile from a platform where rustc isn't available to a platform that rustc can produce binaries for, we'd now get an eval error, right?
All the combinations I tried (e.g. `nix-instantiate -A pkgsCross.aarch64-multiplatform.linux_testing --eval-system riscv64-netbsd`) gives an eval error even earlier, so this doesn't seem a big deal now:

```
error: function 'anonymous lambda' called without required argument 'runtimeShell'
at /home/ma27/Projects/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:8:1
```

Haven't really touched cross builds at this depth, so it might be irrelevant and a stupid question.
