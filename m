From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadershark: init at 0.1
Date: Tue, 09 Jan 2024 23:26:09 +0000
Message-ID: <278171.rc1446721985@nixpkgs.nixlore.dev>
In-Reply-To: <278171.rc1445505618@nixpkgs.nixlore.dev>
References: <278171@nixpkgs.nixlore.dev> <278171.rc1445505618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278171#discussion_r1446721985
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadershark/package.nix b/pkgs/by-name/sh/shadershark/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  passthru.updateScript = (lib.getExe (writeShellApplication {
> +    name = "shader-shark-update-script";
> +    runtimeInputs = [ curl common-updater-scripts ];
> +    text = ''
> +      repo_url=${finalAttrs.src.url}
> +    '' + (builtins.readFile ./update.sh);
> +  }));

Done
