From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somo: init at 1.1.0
Date: Wed, 09 Jul 2025 13:48:20 +0000
Message-ID: <423741.rc2195087574@nixpkgs.nixlore.dev>
In-Reply-To: <423741.rc2194995706@nixpkgs.nixlore.dev>
References: <423741@nixpkgs.nixlore.dev> <423741.rc2194995706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423741#discussion_r2195087574
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/somo/package.nix b/pkgs/by-name/so/somo/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      --fish <("$out/bin/somo" generate-completions fish)
> +  '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/somo";

Usually we don't set this parameter if the default works, so I would prefer to remove this line. Regarding robustness, in #412768 the default has been changed to `meta.mainProgram`.
