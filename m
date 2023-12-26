From: "ivandimitrov8080" <ivandimitrov8080@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] swhkd: init at unstable-2023-10-16
Date: Tue, 26 Dec 2023 08:45:45 +0000
Message-ID: <276788.rc1436335586@nixpkgs.nixlore.dev>
In-Reply-To: <276788.rc1436158314@nixpkgs.nixlore.dev>
References: <276788@nixpkgs.nixlore.dev> <276788.rc1436158314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276788#discussion_r1436335586
X-GitHub-Login: ivandimitrov8080
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, rustPlatform
> +}:
> +let
> +  name = "swhkd";
> +  version = "30f25b5bf99df5f16d91b51a7bd397c1de075085";
> +  buildInputs = with pkgs; [ systemd ];

Hey,

[This answer](https://discourse.nixos.org/t/solved-libudev-replaced-by-udev/18951/3?u=ivandimitrov8080) showed me how to fix a build failure. If I don't specify systemd it doesn't build.
