From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raycast: add passthru.updateScript
Date: Wed, 03 Apr 2024 20:08:21 +0000
Message-ID: <301297.rc1550389583@nixpkgs.nixlore.dev>
In-Reply-To: <301297.rc1550277171@nixpkgs.nixlore.dev>
References: <301297@nixpkgs.nixlore.dev> <301297.rc1550277171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301297#discussion_r1550389583
X-GitHub-Login: 4evy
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

They aren't any errors when running the `updateScript` via `nix-build -A raycast.passthru.updateScript` in both https://github.com/NixOS/nixpkgs/commit/0eab7f06c0c1809a0e00495ace32bd8c3d3daf1c and https://github.com/NixOS/nixpkgs/commit/36cac1a5f09457ce7c52c24bfe1dd96f962950ad
