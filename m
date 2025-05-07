From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Wed, 07 May 2025 22:32:32 +0000
Message-ID: <404973.rc2078581989@nixpkgs.nixlore.dev>
In-Reply-To: <404973@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2078581989
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/overrides/default.nix b/pkgs/development/cuda-modules/overrides/default.nix
> @@ -0,0 +1,9 @@
> [...]
> +lib.mapAttrs'
> +  # Strip the file extension from the name if present, and import the file/directory.
> +  (name: value: {
> +    name = lib.removeSuffix ".nix" name;
> +    value = import (./. + "/${name}");
> +  })
> +  # Make sure to remove this file (default.nix) from the list of files/directories.
> +  (lib.removeAttrs (builtins.readDir ./.) [ "default.nix" ])

Now we're pulling nits, but I suspect there's a complexity difference between this and `concatMap` xDDD
