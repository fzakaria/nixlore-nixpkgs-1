From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mini-redis: init at 0.4.1
Date: Mon, 12 May 2025 14:53:39 +0000
Message-ID: <405626.rc2084870184@nixpkgs.nixlore.dev>
In-Reply-To: <405626.rc2083291239@nixpkgs.nixlore.dev>
References: <405626@nixpkgs.nixlore.dev> <405626.rc2083291239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405626#discussion_r2084870184
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mini-redis/package.nix b/pkgs/by-name/mi/mini-redis/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    openssl
> +  ];
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";

That's weird, I always assumed it was something like `${placeholder "out"}/bin/${meta.mainProgram or pname}`. That works though.
