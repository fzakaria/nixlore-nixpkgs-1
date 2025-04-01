From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ell: 0.71 -> 0.72, iwd: 3.3 -> 3.4
Date: Tue, 01 Apr 2025 17:41:26 +0000
Message-ID: <382128.rc2023384506@nixpkgs.nixlore.dev>
In-Reply-To: <382128.patch.064ef412844a@nixpkgs.nixlore.dev>
References: <382128@nixpkgs.nixlore.dev> <382128.patch.064ef412844a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382128#discussion_r2023384506
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/ell/package.nix b/pkgs/by-name/el/ell/package.nix
> @@ -36,6 +36,11 @@ stdenv.mkDerivation rec {
>    # Runs multiple dbus instances on the same port failing the bind.
>    enableParallelChecking = false;
>  
> +  # 'unit/test-hwdb' fails in the sandbox as it relies on
> +  # '/etc/udev/hwdb.bin' file presence in the sandbox. `nixpkgs` does
> +  # not provide it today in any form. Let's skip the test.
> +  env.XFAIL_TESTS = "unit/test-hwdb";
> +

https://github.com/NixOS/nixpkgs/blob/f680a9ecd4fa48fc00d3a3cd6babb44cc48a4408/nixos/modules/services/hardware/udev.nix#L143-L163

but that's a derivation produced by a NixOS module. So I suppose it's not worth the effort to try to obtain it just for this test. Let's hope it's tested upstream somehow.
