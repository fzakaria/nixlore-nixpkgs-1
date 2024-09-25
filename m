From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: 4.4.1 -> 4.4.3
Date: Wed, 25 Sep 2024 20:06:34 +0000
Message-ID: <343550.rc1775931173@nixpkgs.nixlore.dev>
In-Reply-To: <343550.patch.d87b06135e06@nixpkgs.nixlore.dev>
References: <343550@nixpkgs.nixlore.dev> <343550.patch.d87b06135e06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343550#discussion_r1775931173
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/thelounge/default.nix b/pkgs/applications/networking/irc/thelounge/default.nix
> @@ -35,10 +35,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    hash = "sha256-MM6SgVT7Pjdu96A4eWRucEzT7uNPxBqUDgHKl8mH2C0=";
> +    hash = "sha256-csVrgsEy9HjSBXxtgNG0hcBrR9COlcadhMQrw6BWPc4=";
>    };
>  
> -  nativeBuildInputs = [ nodejs yarn fixup-yarn-lock python3 npmHooks.npmInstallHook ] ++ lib.optional stdenv.hostPlatform.isDarwin cctools;
> +  # Distutils was deprecated in 3.10, and removed in 3.12. This build needs it. An alternative could be adding
> +  # setuptools, but testing with that and 3.12 still fails.
> +  nativeBuildInputs = [ nodejs yarn fixup-yarn-lock python311 npmHooks.npmInstallHook ] ++ lib.optional stdenv.hostPlatform.isDarwin cctools;

Opinionated, but visually and semantically better:

```suggestion
  nativeBuildInputs = [ nodejs yarn fixup-yarn-lock python311 npmHooks.npmInstallHook ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools ];
```
