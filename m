From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] virtualbox & virtualboxGuestAdditions: cleanup
Date: Thu, 02 May 2024 12:24:24 +0000
Message-ID: <303790.rc1587547050@nixpkgs.nixlore.dev>
In-Reply-To: <303790.rc1579784618@nixpkgs.nixlore.dev>
References: <303790@nixpkgs.nixlore.dev> <303790.rc1579784618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303790#discussion_r1587547050
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
> @@ -34,16 +34,14 @@ in stdenv.mkDerivation {
>  
>      env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types -Wno-error=implicit-function-declaration";
>  
> -    nativeBuildInputs = [ patchelf makeWrapper ];
> -    buildInputs = [ virtualBoxNixGuestAdditionsBuilder ] ++ kernel.moduleBuildDependencies;
> +    nativeBuildInputs = [ patchelf makeWrapper virtualBoxNixGuestAdditionsBuilder ] ++ kernel.moduleBuildDependencies;

As the guest additions are already build depending on the kernel I thought that the resulting build would be suitable for the same target architecture as well
