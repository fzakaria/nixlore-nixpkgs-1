From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-call: init at 0.5.16; lk-jwt-service: init at main
Date: Thu, 23 May 2024 14:43:06 +0000
Message-ID: <300966.rc1611830720@nixpkgs.nixlore.dev>
In-Reply-To: <300966.patch.200a4b3a10c4@nixpkgs.nixlore.dev>
References: <300966@nixpkgs.nixlore.dev> <300966.patch.200a4b3a10c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300966#discussion_r1611830720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-call/package.nix b/pkgs/by-name/el/element-call/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +}:
> +
> +let
> +  os = if stdenv.isDarwin then "osx" else "linux";
> +  offlineCacheHash = {
> +    linux = "sha256-xVpObAJEsHVS0+bvasQZ97PRRUdtvXpiV03qt29tz8c=";
> +    osx = "sha256-bHc1FjvKDTL5apJqgXv7zk1z1WF68B3T7ibV7ZX3DWM=";
> +  }.${os};

Please use this style https://github.com/NixOS/nixpkgs/blob/1461dbbee35356d6aea102da072df380b0a5749c/pkgs/applications/editors/vscode/vscode.nix#L22-L38 to not fallback to linux on any other platform and throw correct.
