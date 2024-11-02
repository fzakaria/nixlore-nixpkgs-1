From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.accelerate: Bump version 1.0.0 -> 1.1.0 and fix few things
Date: Sat, 02 Nov 2024 18:29:25 +0000
Message-ID: <353184.rc1826645442@nixpkgs.nixlore.dev>
In-Reply-To: <353184.rc1826611830@nixpkgs.nixlore.dev>
References: <353184@nixpkgs.nixlore.dev> <353184.rc1826611830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353184#discussion_r1826645442
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
> @@ -113,6 +115,31 @@ buildPythonPackage rec {
>        "test_init_trackers"
>        "test_log"
>        "test_log_with_tensor"
> +
> +      # After enabling MPS in pytorch, these tests started failing

Yes, that's why they are in the block which checks for stdenv.hostPlatform.isDarwin
