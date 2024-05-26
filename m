From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Sun, 26 May 2024 21:38:07 +0000
Message-ID: <295155.rc1615332164@nixpkgs.nixlore.dev>
In-Reply-To: <295155.patch.b0fcfa88cf11@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev> <295155.patch.b0fcfa88cf11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#discussion_r1615332164
X-GitHub-Login: pbsds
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

```suggestion
    # `name` MUST be `hare`, since its role is to replace the hare binary.
```
