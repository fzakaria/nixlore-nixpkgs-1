From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: 1.15.0-rc.3 -> 1.17.5
Date: Thu, 02 Jan 2025 11:31:02 +0000
Message-ID: <367769.rc1900785085@nixpkgs.nixlore.dev>
In-Reply-To: <367769.patch.71f11f66a0cc@nixpkgs.nixlore.dev>
References: <367769@nixpkgs.nixlore.dev> <367769.patch.71f11f66a0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367769#discussion_r1900785085
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
> @@ -37,9 +37,9 @@ writeScriptBin "nvidia-cdi-generator" ''
>      ${lib.getExe' nvidia-container-toolkit "nvidia-ctk"} cdi generate \
>        --format json \
>        --device-name-strategy ${deviceNameStrategy} \
> -      --ldconfig-path ${lib.getExe' glibc "ldconfig"} \
> +      --ldconfig-path ${lib.getExe' glibc.bin "ldconfig"} \

Huh, I thought `getExe` would select `.bin` automatically?
