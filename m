From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lrcget: init at 0.4.0
Date: Sun, 16 Jun 2024 04:51:31 +0000
Message-ID: <318068.rc1641609790@nixpkgs.nixlore.dev>
In-Reply-To: <318068.rc1641609694@nixpkgs.nixlore.dev>
References: <318068@nixpkgs.nixlore.dev> <318068.rc1641609694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318068#discussion_r1641609790
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    '';
> +  };
> +
> +  # copy the frontend static resources to final build directory
> +  # Also modify tauri.conf.json so that it expects the resources at the new location
> +  postPatch = ''
> +    mkdir -p frontend
> +    cp -r ${frontend}/* frontend

You can probably simplify the `cp` here too. `cp $frontend ./` should do it
