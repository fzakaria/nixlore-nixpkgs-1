From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_29: fix loongarch64-linux build
Date: Wed, 28 May 2025 14:02:04 +0000
Message-ID: <411717.rc2112005396@nixpkgs.nixlore.dev>
In-Reply-To: <411717.patch.0269995815f7@nixpkgs.nixlore.dev>
References: <411717@nixpkgs.nixlore.dev> <411717.patch.0269995815f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411717#discussion_r2112005396
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/modular/packaging/components.nix b/pkgs/tools/package-management/nix/modular/packaging/components.nix
> @@ -155,6 +155,7 @@ let
>        // lib.optionalAttrs (
>          stdenv.isLinux
>          && !(stdenv.hostPlatform.isStatic && stdenv.system == "aarch64-linux")
> +        && !(stdenv.system == "loongarch64-linux")

@wegank could you also add this fix in nix upstream? we have the same instruction there.
