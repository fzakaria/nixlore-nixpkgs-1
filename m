From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: drop outdated aliases
Date: Tue, 30 Jul 2024 07:54:18 +0000
Message-ID: <331017.rc1696496375@nixpkgs.nixlore.dev>
In-Reply-To: <331017.patch.bb429ba52d3b@nixpkgs.nixlore.dev>
References: <331017@nixpkgs.nixlore.dev> <331017.patch.bb429ba52d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331017#discussion_r1696496375
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/aliases.nix b/pkgs/development/cuda-modules/aliases.nix
> @@ -1,18 +1,13 @@
> [...]
> -    mkRenamed "autoAddDriverRunpath" "pkgs.autoAddDriverRunpath"
> -      final.pkgs.autoAddDriverRunpath; # Added 2024-03-30
> -  autoAddOpenGLRunpathHook =
> -    mkRenamed "autoAddOpenGLRunpathHook" "pkgs.autoAddDriverRunpathHook"
> -      final.pkgs.autoAddDriverRunpath; # Added 2024-03-30
> -}
> +  # mkRenamed =
> +  #   oldName: newName: newPkg:

An arbitrary alternative: one could keep `mkRenamed` and return a `mapAttrs mkRenamed { }`. I'm fine with the comment though
