From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gupnp-igd:_1.2.0_=E2=86=92_1.6.0;_gupnp-igd:_re?= =?utf-8?q?factor;_libnice:_refactor_and_switch_to_gupnp-igd=5F1=5F6?=
Date: Tue, 01 Apr 2025 18:24:58 +0000
Message-ID: <395063.rc2023472110@nixpkgs.nixlore.dev>
In-Reply-To: <395063.rc2023355870@nixpkgs.nixlore.dev>
References: <395063@nixpkgs.nixlore.dev> <395063.rc2023355870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395063#discussion_r2023472110
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnice/package.nix b/pkgs/by-name/li/libnice/package.nix
> @@ -39,7 +39,13 @@ stdenv.mkDerivation rec {
> [...]
>        url = "https://gitlab.freedesktop.org/libnice/libnice/commit/d470c4bf4f2449f7842df26ca1ce1efb63452bc6.patch";
> -      sha256 = "0z74vizf92flfw1m83p7yz824vfykmnm0xbnk748bnnyq186i6mg";
> +      hash = "sha256-r5poUMDe2oXImXZ1UG2d3m0i0PfnDlQDd9SJ5H7c5Hw=";
> +    })
> +    # Bumps the gupnp_igd_dep version requested to 1.6
> +    # https://gitlab.freedesktop.org/libnice/libnice/-/merge_requests/255
> +    (fetchpatch {
> +      url = "https://gitlab.freedesktop.org/libnice/libnice/commit/7255d6376fad2c88eaadf1278ee8947181230866.patch";

Done but now failing with this:
```nix
error:
       … while calling the 'abort' builtin
         at /nix/store/9qd2bi98nh9yd4axm9zr16zln01w62q3-source/lib/customisation.nix:312:7:
          311|     else
          312|       abort "lib.customisation.callPackageWith: ${error}";
             |       ^
          313|

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "gupnp-igd_1_6" at /home/binary/.github/nixpkgs/pkgs/by-name/li/libnice/package.nix:14'
```
