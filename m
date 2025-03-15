From: "nathanregner" <nathanregner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-language-service-cli: init at 3.5.0
Date: Sat, 15 Mar 2025 17:00:40 +0000
Message-ID: <384397.rc1997063746@nixpkgs.nixlore.dev>
In-Reply-To: <384397.rc1996866552@nixpkgs.nixlore.dev>
References: <384397@nixpkgs.nixlore.dev> <384397.rc1996866552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384397#discussion_r1997063746
X-GitHub-Login: nathanregner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphql-language-service-cli/package.nix b/pkgs/by-name/gr/graphql-language-service-cli/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  '';
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
> +
> +  passthru = {
> +    updateScript = gitUpdater {

Great catch. Unfortunately there are a ton of tags upstream, so nix-update fails to match any. Manually passing a version to nix-update seems to do the trick

Verified here: https://github.com/NixOS/nixpkgs/compare/master...nathanregner:graphql-language-service-cli-test?body=&expand=1
