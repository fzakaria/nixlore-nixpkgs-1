From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.spsdk: 2.0.1 -> 2.1.0
Date: Tue, 20 Feb 2024 21:13:19 +0000
Message-ID: <289865.rc1496517459@nixpkgs.nixlore.dev>
In-Reply-To: <289865.patch.9e37aaffb633@nixpkgs.nixlore.dev>
References: <289865@nixpkgs.nixlore.dev> <289865.patch.9e37aaffb633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289865#discussion_r1496517459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
> @@ -1,20 +1,37 @@
> [...]
> -, qt-material
>  }:
>  
> -buildPythonApplication rec {
> +let
> +  python = python3.override {
> +    packageOverrides = self: super: {
> +      cryptography = super.cryptography.overridePythonAttrs (old: rec {

We should comment that this is because of spsdk not necessarily nitrokey-app2
