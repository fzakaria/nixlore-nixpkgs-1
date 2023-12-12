From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librealsense: 2.45.0 -> 2.54.2
Date: Tue, 12 Dec 2023 08:11:11 +0000
Message-ID: <273539.rc1423599237@nixpkgs.nixlore.dev>
In-Reply-To: <273539.patch.a52660a52dbf@nixpkgs.nixlore.dev>
References: <273539@nixpkgs.nixlore.dev> <273539.patch.a52660a52dbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273539#discussion_r1423599237
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
> @@ -42,22 +42,9 @@ stdenv.mkDerivation rec {
> [...]
> -    # https://github.com/IntelRealSense/librealsense/pull/9253
> -    (fetchpatch {
> -      url = "https://github.com/IntelRealSense/librealsense/commit/beb4c44debc8336de991c983274cad841eb5c323.patch";
> -      sha256 = "05mxsd2pz3xrvywdqyxkwdvxx8hjfxzcgl51897avz4v2j89pyq8";
> -    })
> -    ./py_sitepackage_dir.patch
>      ./py_pybind11_no_external_download.patch
>    ];

```suggestion

  preInstall = ''
    export HOME="$(mktemp -d)"
  '';

```
