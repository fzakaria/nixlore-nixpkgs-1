From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] virtualbox & virtualboxGuestAdditions: cleanup
Date: Thu, 25 Apr 2024 16:21:56 +0000
Message-ID: <303790.rc1579784618@nixpkgs.nixlore.dev>
In-Reply-To: <303790.patch.81f4b1d0a5f9@nixpkgs.nixlore.dev>
References: <303790@nixpkgs.nixlore.dev> <303790.patch.81f4b1d0a5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303790#discussion_r1579784618
X-GitHub-Login: blitz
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

Given that we need the guest additions for the target architecture, why did you move it to `nativeBuildInputs`?
