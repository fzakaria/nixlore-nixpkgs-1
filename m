From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/release.nix: enable pkgsLLVM
Date: Sun, 22 Dec 2024 17:30:43 +0000
Message-ID: <330567.rc1895003293@nixpkgs.nixlore.dev>
In-Reply-To: <330567.rc1894992560@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev> <330567.rc1894992560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567#discussion_r1895003293
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -192,7 +196,7 @@ let
>                                nixpkgsFun { inherit crossSystem; })
>                                lib.systems.examples;
>  
> -    pkgsLLVM = nixpkgsFun {
> +    pkgsLLVM = if stdenv.hostPlatform.isDarwin then self else nixpkgsFunSub {

The problem is some attributes in CUDA disappears in Darwin which causes Darwin evals to fail. From a UX perspective, this looks better but practically this is a harder problem to solve.
