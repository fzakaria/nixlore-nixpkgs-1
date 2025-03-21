From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-language-server: fix dynamically linked error in copilot-language-server derivation
Date: Fri, 21 Mar 2025 22:09:51 +0000
Message-ID: <391748.rc2008404429@nixpkgs.nixlore.dev>
In-Reply-To: <391748.patch.b4915b8bb6f2@nixpkgs.nixlore.dev>
References: <391748@nixpkgs.nixlore.dev> <391748.patch.b4915b8bb6f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391748#discussion_r2008404429
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
> @@ -37,10 +36,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +  buildInputs = [ stdenv.cc.cc.lib ];
> +
>    installPhase = ''
>      runHook preInstall
>  
> -    install -Dt "$out"/bin "${os}-${arch}"/copilot-language-server

Why removing this ?
