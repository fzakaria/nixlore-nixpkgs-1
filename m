From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-uml: fix --version output
Date: Wed, 23 Oct 2024 15:37:26 +0000
Message-ID: <350575.rc1813058300@nixpkgs.nixlore.dev>
In-Reply-To: <350575.rc1812836403@nixpkgs.nixlore.dev>
References: <350575@nixpkgs.nixlore.dev> <350575.rc1812836403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350575#discussion_r1813058300
X-GitHub-Login: Aleksanaa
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

Both are acceptable for me, but I don't think it will make sense to add both at the same time. It adds meaningless build overhead.
