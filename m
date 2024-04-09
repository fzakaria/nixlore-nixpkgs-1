From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 4.9.3 -> 5.0.1
Date: Tue, 09 Apr 2024 17:28:06 +0000
Message-ID: <301553.rc1558056612@nixpkgs.nixlore.dev>
In-Reply-To: <301553.patch.f5b40ab6b5b3@nixpkgs.nixlore.dev>
References: <301553@nixpkgs.nixlore.dev> <301553.patch.f5b40ab6b5b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301553#discussion_r1558056612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
> @@ -57,21 +58,27 @@ let
> [...]
> -    hash = "sha256-PdAXcXtc/Jl3ttWWB6TciiOwWescJ51Glhf2ZhOw550=";
> +    hash = "sha256-XgLrPLswLmaB9FYXKEMLP+7KT/OY50z3JKz8DvMLrEE=";
>    };
>  
>    patches = [
> +    (substituteAll {
> +      src = ./hardcode-paths.patch;
> +      inherit crun runc gvisor youki conmon;

I think we should try to limit this to what is useful. I thin kcrun is in almost every case better than runc, so we can drop that.

see https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/8/html/building_running_and_managing_containers/selecting-a-container-runtime_building-running-and-managing-containers#con_the-crun-container-runtime_selecting-a-container-runtime
