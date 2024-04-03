From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raycast: add passthru.updateScript
Date: Wed, 03 Apr 2024 18:42:01 +0000
Message-ID: <301297.rc1550277171@nixpkgs.nixlore.dev>
In-Reply-To: <301297.patch.36cac1a5f094@nixpkgs.nixlore.dev>
References: <301297@nixpkgs.nixlore.dev> <301297.patch.36cac1a5f094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301297#discussion_r1550277171
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/raycast/default.nix b/pkgs/os-specific/darwin/raycast/default.nix
> @@ -32,6 +33,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  passthru = {
> +    updateScript = writeScript "raycast-update-script" ''

IMO it's better to use `writeShellApplication` than `writeScript`
