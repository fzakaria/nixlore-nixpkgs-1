From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/stage-2-init: support nosuid/nodev mount options for /nix/store
Date: Sat, 17 May 2025 04:18:12 +0000
Message-ID: <406184.rc2093892563@nixpkgs.nixlore.dev>
In-Reply-To: <406184.patch.aa3e5a273888@nixpkgs.nixlore.dev>
References: <406184@nixpkgs.nixlore.dev> <406184.patch.aa3e5a273888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406184#discussion_r2093892563
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
> @@ -38,6 +38,16 @@ let
> [...]
>  {
> +  imports = [
> +    (lib.mkRemovedOptionModule
> +      [
> +        "boot"
> +        "readOnlyNixStore"
> +      ]
> +      "Please use the new option `boot.nixStoreMountOpts' to define mount options for the Nix store, including 'ro'"

small point: Don't include the word `new`. It won't be new forever but this message will probably exist forever.
