From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Wed, 18 Jun 2025 20:28:16 +0000
Message-ID: <417630.rc2155438526@nixpkgs.nixlore.dev>
In-Reply-To: <417630.patch.8dd338f83179@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev> <417630.patch.8dd338f83179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#discussion_r2155438526
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/structurizr-cli/package.nix b/pkgs/by-name/st/structurizr-cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    $out/bin/structurizr-cli help > /dev/null
> +  '';

I think that this can be removed if you use `versionCheckHook`.
