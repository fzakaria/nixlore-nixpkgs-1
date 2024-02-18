From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-profiles-daemon: 0.13 -> 0.20
Date: Sun, 18 Feb 2024 13:30:20 +0000
Message-ID: <289748.rc1493767352@nixpkgs.nixlore.dev>
In-Reply-To: <289748.patch.93679d4d0ab7@nixpkgs.nixlore.dev>
References: <289748@nixpkgs.nixlore.dev> <289748.patch.93679d4d0ab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289748#discussion_r1493767352
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
> @@ -101,7 +102,8 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      patchShebangs --build \
>        tests/integration-test.py \
> -      tests/unittest_inspector.py
> +      tests/unittest_inspector.py \
> +      src/powerprofilesctl

This makes it so that build python (including `dbusmock`) is used as interpreter of `$out/bin/powerprofilesctl`.
