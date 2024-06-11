From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] srgn: init at 0.12.0
Date: Tue, 11 Jun 2024 22:28:21 +0000
Message-ID: <308346.rc1635547843@nixpkgs.nixlore.dev>
In-Reply-To: <308346.rc1587049430@nixpkgs.nixlore.dev>
References: <308346@nixpkgs.nixlore.dev> <308346.rc1587049430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308346#discussion_r1635547843
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srgn/package.nix b/pkgs/by-name/sr/srgn/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +  cargoHash = "sha256-jy7KHcdkI+T8GbT6gH9ppJhQvhv/NPe+jRWKuybtQC4=";
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''
> +    for shell in bash zsh fish; do
> +      installShellCompletion --cmd ${lib.escapeShellArg meta.mainProgram} "--$shell" <("$out/bin/${meta.mainProgram}" --completions "$shell")
> +    done
> +  '';

the unrolled version is more common to see in nixpkgs /shrug
