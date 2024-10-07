From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: 0.6.0 -> 0.6.1
Date: Mon, 07 Oct 2024 06:03:40 +0000
Message-ID: <346901.rc1789552304@nixpkgs.nixlore.dev>
In-Reply-To: <346901.rc1789294275@nixpkgs.nixlore.dev>
References: <346901@nixpkgs.nixlore.dev> <346901.rc1789294275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346901#discussion_r1789552304
X-GitHub-Login: GaetanLepage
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

> placeholder is like map available without any prefix.

Was that a suggestion ?
