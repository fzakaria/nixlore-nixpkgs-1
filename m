From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mmengine: 0.10.5 -> 0.10.6
Date: Mon, 13 Jan 2025 16:02:51 +0000
Message-ID: <373421.rc1913431842@nixpkgs.nixlore.dev>
In-Reply-To: <373421.patch.fc747102592a@nixpkgs.nixlore.dev>
References: <373421@nixpkgs.nixlore.dev> <373421.patch.fc747102592a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373421#discussion_r1913431842
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmengine/default.nix b/pkgs/development/python-modules/mmengine/default.nix
> @@ -131,7 +114,5 @@ buildPythonPackage rec {
>      changelog = "https://github.com/open-mmlab/mmengine/releases/tag/v${version}";
>      license = with lib.licenses; [ asl20 ];
>      maintainers = with lib.maintainers; [ rxiao ];
> -    broken =
> -      stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);

- `aarch64-linux` seems to be working just fine, so I re-enabled it
- `darwin` is already not available (because of some dependency requiring CUDA. Hence, there is no real reason to keep it on this list (especially without any comment)
