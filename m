From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: clean up colliding files
Date: Tue, 26 Dec 2023 20:56:31 +0000
Message-ID: <276940.rc1436611209@nixpkgs.nixlore.dev>
In-Reply-To: <276940.rc1436611114@nixpkgs.nixlore.dev>
References: <276940@nixpkgs.nixlore.dev> <276940.rc1436611114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276940#discussion_r1436611209
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/lean4/default.nix b/pkgs/applications/science/logic/lean4/default.nix
> @@ -31,6 +31,11 @@ stdenv.mkDerivation rec {
>      patchShebangs stage0/src/bin/ src/bin/
>    '';
>  
> +  postInstall = ''
> +    mkdir -p $out/share/doc/lean4
> +    mv $out/LICENSE* $out/share/doc/lean4
> +  '';
> +

Sure.
