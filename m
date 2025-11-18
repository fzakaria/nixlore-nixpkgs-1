From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groestlcoin: 28.0 -> 29.0
Date: Tue, 18 Nov 2025 23:19:53 +0000
Message-ID: <404353.rc2539923998@nixpkgs.nixlore.dev>
In-Reply-To: <404353.patch.c9388a0938e8@nixpkgs.nixlore.dev>
References: <404353@nixpkgs.nixlore.dev> <404353.patch.c9388a0938e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404353#discussion_r2539923998
X-GitHub-Login: SuperSandro2000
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

I think there is a newer hook to do this. Can you check other packages to convert this?
