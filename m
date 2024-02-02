From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atlauncher: refactor
Date: Fri, 02 Feb 2024 13:36:50 +0000
Message-ID: <283227.rc1476070315@nixpkgs.nixlore.dev>
In-Reply-To: <283227.rc1476008053@nixpkgs.nixlore.dev>
References: <283227@nixpkgs.nixlore.dev> <283227.rc1476008053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283227#discussion_r1476070315
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -39,22 +38,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      exec = finalAttrs.pname;
> -      icon = finalAttrs.pname;
> -      desktopName = "ATLauncher";
>        categories = [ "Game" ];
> +      desktopName = "ATLauncher";
> +      exec = "atlauncher";
> +      icon = finalAttrs.pname;
> +      name = finalAttrs.pname;

Yeah, I've seen that issue. Didn't know it applied to more than just the binary output(s).

So, I change this for both `icon` and `name`, right?
