From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mrpack-install: init at 0.16.10
Date: Wed, 12 Mar 2025 13:10:29 +0000
Message-ID: <381959.rc1991470401@nixpkgs.nixlore.dev>
In-Reply-To: <381959.patch.a6f2e1f2f148@nixpkgs.nixlore.dev>
References: <381959@nixpkgs.nixlore.dev> <381959.patch.a6f2e1f2f148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381959#discussion_r1991470401
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mrpack-install/package.nix b/pkgs/by-name/mr/mrpack-install/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  doCheck = false; # Fetches metadata from the internet, which fails while sandboxed
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  postInstall = ''

This should be conditional. #308283
