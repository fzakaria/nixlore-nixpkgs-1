From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-uml: fix --version output
Date: Wed, 23 Oct 2024 15:35:13 +0000
Message-ID: <350575.rc1813054518@nixpkgs.nixlore.dev>
In-Reply-To: <350575.rc1812836403@nixpkgs.nixlore.dev>
References: <350575@nixpkgs.nixlore.dev> <350575.rc1812836403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350575#discussion_r1813054518
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clang-uml/package.nix b/pkgs/by-name/cl/clang-uml/package.nix
> @@ -72,6 +76,12 @@ stdenv.mkDerivation (finalAttrs: {
>    dontFixup = debug;
>    dontStrip = debug;
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.tests.version = testers.testVersion { package = clang-uml; };

It would be fine by me to only add one of them :)
