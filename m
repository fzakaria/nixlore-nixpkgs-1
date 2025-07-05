From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex: 0.1.2504301751 -> 0.2.0 (rust version)
Date: Sat, 05 Jul 2025 12:07:29 +0000
Message-ID: <418238.rc2187174865@nixpkgs.nixlore.dev>
In-Reply-To: <418238.patch.587c9559d089@nixpkgs.nixlore.dev>
References: <418238@nixpkgs.nixlore.dev> <418238.patch.587c9559d089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418238#discussion_r2187174865
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -1,80 +1,58 @@
> [...]
> -  '';
> +  checkFlags = [
> +    "--skip=keeps_previous_response_id_between_tasks" # Requires network access
> +    "--skip=retries_on_early_close" # Requires network access
> +  ];
>  
>    doInstallCheck = true;
> -  nativeInstallCheckInputs = [ versionCheckHook ];

Why removing this ?
