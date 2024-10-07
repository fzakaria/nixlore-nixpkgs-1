From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: 0.6.0 -> 0.6.1
Date: Mon, 07 Oct 2024 10:00:23 +0000
Message-ID: <346901.rc1789912320@nixpkgs.nixlore.dev>
In-Reply-To: <346901.rc1789294275@nixpkgs.nixlore.dev>
References: <346901@nixpkgs.nixlore.dev> <346901.rc1789294275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346901#discussion_r1789912320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mission-center/package.nix b/pkgs/by-name/mi/mission-center/package.nix
> @@ -133,6 +145,12 @@ stdenv.mkDerivation rec {
>      patchShebangs data/hwdb/generate_hwdb.py
>    '';
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgram = "${builtins.placeholder "out"}/bin/${meta.mainProgram}";

You can just use placeholder like map without the builtins. prefix.
