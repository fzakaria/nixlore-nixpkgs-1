From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] _1password: modernize; 2.29.0 -> 2.30.0
Date: Tue, 22 Oct 2024 23:33:11 +0000
Message-ID: <350504.rc1811563324@nixpkgs.nixlore.dev>
In-Reply-To: <350504.rc1811540164@nixpkgs.nixlore.dev>
References: <350504@nixpkgs.nixlore.dev> <350504.rc1811540164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350504#discussion_r1811563324
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
> @@ -78,14 +78,10 @@ stdenv.mkDerivation {
>  
>    doInstallCheck = true;
>  
> -  installCheckPhase = ''
> -    $out/bin/${mainProgram} --version
> -  '';
> +  versionCheckProgram = "${builtins.placeholder "out"}/bin/${mainProgram}";
> +  versionCheckProgramArg = [ "--version" ];

Yeah, it defaults to `pname` https://github.com/NixOS/nixpkgs/blob/ee8bdf4f09fdb4809ff8f2202decbfd02450edc3/pkgs/by-name/ve/versionCheckHook/hook.sh#L35 and the arg is to limit it to only checking `--version` instead of doing `--help`. https://github.com/NixOS/nixpkgs/blob/ee8bdf4f09fdb4809ff8f2202decbfd02450edc3/pkgs/by-name/ve/versionCheckHook/hook.sh#L45

`op --help` doesn't contain the version so we dont waste time calling it.
