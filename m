From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] _1password: modernize; 2.29.0 -> 2.30.0
Date: Tue, 22 Oct 2024 22:58:42 +0000
Message-ID: <350504.rc1811540164@nixpkgs.nixlore.dev>
In-Reply-To: <350504.patch.545b9f67b549@nixpkgs.nixlore.dev>
References: <350504@nixpkgs.nixlore.dev> <350504.patch.545b9f67b549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350504#discussion_r1811540164
X-GitHub-Login: dotlambda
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

Aren't those the default?
