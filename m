From: "asauzeau" <asauzeau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fleet: 4.67.1 -> 4.67.2, fleetctl: 4.67.1 -> 4.67.2 and keep in sync with fleet
Date: Wed, 30 Apr 2025 19:31:58 +0000
Message-ID: <402876.rc2069322746@nixpkgs.nixlore.dev>
In-Reply-To: <402876.patch.e1b2c7837871@nixpkgs.nixlore.dev>
References: <402876@nixpkgs.nixlore.dev> <402876.patch.e1b2c7837871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402876#discussion_r2069322746
X-GitHub-Login: asauzeau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fleetctl/package.nix b/pkgs/by-name/fl/fleetctl/package.nix
> @@ -1,49 +1,46 @@
> [...]
> -    versionCheckHook
>    ];
>  
>    # Try to access /var/empty/.goquery/history subfolders
>    doCheck = !stdenv.hostPlatform.isDarwin;
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook

Are you sure that doInstallCheck=true isn't necessary here ?
