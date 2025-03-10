From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qhexedit2: 0.8.9 -> 0.8.10
Date: Mon, 10 Mar 2025 22:06:26 +0000
Message-ID: <373802.rc1988089839@nixpkgs.nixlore.dev>
In-Reply-To: <373802.patch.05316ccdd16f@nixpkgs.nixlore.dev>
References: <373802@nixpkgs.nixlore.dev> <373802.patch.05316ccdd16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373802#discussion_r1988089839
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qh/qhexedit2/package.nix b/pkgs/by-name/qh/qhexedit2/package.nix
> @@ -48,11 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  passthru = {
> -    updateScript = nix-update-script { };
> -    # I would use testers.testVersion except for some reason it fails, even with my patches that add a --version flag
> -    # TODO: Debug why testVersion reports a non-zero status code in the nix sandbox
> -  };
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
> +  doInstallCheck = false; # I don't know why this is failing

If $HOME does not exist and XDG_CONFIG_HOME is unset, it will crash with a floating point exception.
Maybe writableTmpDirAsHome would help?
