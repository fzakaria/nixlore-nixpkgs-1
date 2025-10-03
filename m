From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pycrdt-websocket: 0.15.5 -> 0.16.0
Date: Fri, 03 Oct 2025 10:41:13 +0000
Message-ID: <415782.rc2401497855@nixpkgs.nixlore.dev>
In-Reply-To: <415782.rc2181086790@nixpkgs.nixlore.dev>
References: <415782@nixpkgs.nixlore.dev> <415782.rc2181086790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415782#discussion_r2401497855
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-server-ydoc/default.nix b/pkgs/development/python-modules/jupyter-server-ydoc/default.nix
> @@ -13,6 +14,18 @@
>    jupyter-collaboration,
>  }:
>  
> +let
> +  # pycrdt-websocket got breaking changes in 0.16.0 which break this package.
> +  pycrdt-websocket' = pycrdt-websocket.overridePythonAttrs (rec {

Such overrides wouldn't be allowed within `python3Packages` anyway.
