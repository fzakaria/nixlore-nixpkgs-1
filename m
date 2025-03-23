From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-language-server: fix dynamically linked error in copilot-language-server derivation
Date: Sun, 23 Mar 2025 07:47:37 +0000
Message-ID: <391748.rc2009039020@nixpkgs.nixlore.dev>
In-Reply-To: <391748.patch.b4915b8bb6f2@nixpkgs.nixlore.dev>
References: <391748@nixpkgs.nixlore.dev> <391748.patch.b4915b8bb6f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391748#discussion_r2009039020
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
> @@ -37,6 +37,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    versionCheckHook
> +  ];
> +  buildInputs = [ stdenv.cc.cc.lib ];
> +
> +  doCheck = true;
> +  checkFlags = [ "--version" ];

```suggestion
  checkFlags = "--version";
```
First time I see this attribute. Is it really needed ? Check how it is done in Typst to get some inspiration.
