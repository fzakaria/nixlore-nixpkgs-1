From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaml2json: cleanup, add versionCheckHook, nix-update-script
Date: Wed, 09 Jul 2025 02:59:06 +0000
Message-ID: <423344.rc2193905049@nixpkgs.nixlore.dev>
In-Reply-To: <423344.rc2193786882@nixpkgs.nixlore.dev>
References: <423344@nixpkgs.nixlore.dev> <423344.rc2193786882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423344#discussion_r2193905049
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaml2json/package.nix b/pkgs/by-name/ya/yaml2json/package.nix
> @@ -24,11 +26,18 @@ buildGoModule rec {
>      "-w"
>    ];
>  
> -  meta = with lib; {
> +  nativeCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

Yeah. It just speeds things up. --help is the default for whatever reason then it tries --version after that.
