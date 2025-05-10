From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] udev: select by config.withSystemd
Date: Sat, 10 May 2025 19:21:30 +0000
Message-ID: <405551.rc2083273568@nixpkgs.nixlore.dev>
In-Reply-To: <405551.patch.6e2e9d7d00ee@nixpkgs.nixlore.dev>
References: <405551@nixpkgs.nixlore.dev> <405551.patch.6e2e9d7d00ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405551#discussion_r2083273568
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
> @@ -181,14 +181,17 @@ stdenv.mkDerivation rec {
> [...]
> -    lvm2 = recurseIntoAttrs nixosTests.lvm2;
> -
> -    # https://github.com/NixOS/nixpkgs/issues/369732
> -    lvm2-fhs-env = buildFHSEnv {
> -      name = "lvm2-fhs-env-test";
> -      targetPkgs = p: [ p.lvm2 ];
> +  passthru = {
> +    features = { inherit (udev.passthru.features) withSystemd; };

Similar to what I said for `umockdev`, I don't think every package consuming `libudev` needs to export this parameter.
