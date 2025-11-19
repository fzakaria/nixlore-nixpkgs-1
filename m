From: "gruve-p" <gruve-p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groestlcoin: 28.0 -> 29.0
Date: Wed, 19 Nov 2025 08:20:45 +0000
Message-ID: <404353.rc2540994084@nixpkgs.nixlore.dev>
In-Reply-To: <404353.rc2539923998@nixpkgs.nixlore.dev>
References: <404353@nixpkgs.nixlore.dev> <404353.rc2539923998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404353#discussion_r2540994084
X-GitHub-Login: gruve-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/groestlcoin/default.nix b/pkgs/applications/blockchains/groestlcoin/default.nix
> @@ -112,7 +110,16 @@ stdenv.mkDerivation rec {
> [...]
> +  __darwinAllowLocalNetworking = true;
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgram = "${placeholder "out"}/bin/groestlcoin-cli";
> +  versionCheckProgramArg = "--version";
> +  doInstallCheck = true;

You means something else than `versionCheckHook` ?
I see its still being used: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+versionCheckHook&type=pullrequests
