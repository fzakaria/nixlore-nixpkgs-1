From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwax: init at version 1.9
Date: Fri, 31 Jan 2025 09:11:48 +0000
Message-ID: <377421.rc1936913928@nixpkgs.nixlore.dev>
In-Reply-To: <377421.rc1934212617@nixpkgs.nixlore.dev>
References: <377421@nixpkgs.nixlore.dev> <377421.rc1934212617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377421#discussion_r1936913928
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwax/package.nix b/pkgs/by-name/xw/xwax/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp xwax  $out/bin/xwax
> +    runHook postInstall
> +  '';
> +

Try `versionCheckProgramArg = "-h";`, I think the hook will accept the version number anywhere in the output.
