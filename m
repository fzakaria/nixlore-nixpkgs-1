From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: use new completions
Date: Mon, 16 Jun 2025 11:43:20 +0000
Message-ID: <417218.rc2149743912@nixpkgs.nixlore.dev>
In-Reply-To: <417218.rc2149728103@nixpkgs.nixlore.dev>
References: <417218@nixpkgs.nixlore.dev> <417218.rc2149728103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417218#discussion_r2149743912
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -314,6 +315,9 @@ rec {
>          outputs = [ "out" ];
>  
>          installPhase =
> +          let
> +            emulator = stdenv.hostPlatform.emulator buildPackages;
> +          in

Thanks. Tried to fix that in https://github.com/NixOS/nixpkgs/commit/767a4e910e3283644314b0602689f2c6e92a28b7.
