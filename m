From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Mon, 27 May 2024 17:02:11 +0000
Message-ID: <295155.rc1616271334@nixpkgs.nixlore.dev>
In-Reply-To: <295155.rc1615332164@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev> <295155.rc1615332164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#discussion_r1616271334
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/hook.nix b/pkgs/by-name/ha/hare/hook.nix
> @@ -0,0 +1,56 @@
> [...]
> +  stdenv,
> +  writeShellApplication,
> +}:
> +let
> +  arch = stdenv.targetPlatform.uname.processor;
> +  harePropagationInputs = builtins.attrValues { inherit (hare) harec qbe; };
> +  hareWrappedScript = writeShellApplication {
> +    # `name` MUST be `hare`, since its role its to replace the hare binary.

Fixed the typo.
