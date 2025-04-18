From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Fri, 18 Apr 2025 13:58:29 +0000
Message-ID: <383648.rc2050667378@nixpkgs.nixlore.dev>
In-Reply-To: <383648.patch.043453c44422@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev> <383648.patch.043453c44422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#discussion_r2050667378
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
> @@ -44,74 +35,66 @@ let
> [...]
> +  ## a single FOD, and unpack it in configurePhase
> +  nodeModules =
> +    runCommand "openvscode-server-node-modules"
> +      {
> +        inherit (finalAttrs) src nativeBuildInputs;
> +        outputHashMode = "recursive";
> +        outputHashAlgo = "sha256";
> +        outputHash = "sha256-5YRYCMrGi8DsJcH1SJtJhbdVEEaZ9WI467xGl1ClglY=";

I'm getting (on aarch64-darwin in case that matters)
```
error: hash mismatch in fixed-output derivation '/nix/store/y16py0i43vhgnqh9sbn1n61b749zk7fx-openvscode-server-node-modules.drv':
         specified: sha256-5YRYCMrGi8DsJcH1SJtJhbdVEEaZ9WI467xGl1ClglY=
            got:    sha256-e5wYVTVI8mdzAEnFVxWSCANJDsOIAiKTx8Xy2F6klKU=
```
