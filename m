From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-settings: add libraries to runpath
Date: Sun, 08 Dec 2024 13:27:08 +0000
Message-ID: <318131.rc1874818325@nixpkgs.nixlore.dev>
In-Reply-To: <318131.patch.c45442fb64d5@nixpkgs.nixlore.dev>
References: <318131@nixpkgs.nixlore.dev> <318131.patch.c45442fb64d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318131#discussion_r1874818325
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
> @@ -64,6 +65,12 @@ let
>      '';
>    };
>  
> +  runtimeDependencies = [
> +    libglvnd libXrandr

In that case, add libXv here.

And I think these are picked up by autoPatchelfHook if you add it, meaning you don't need to modify the rpath yourself.
