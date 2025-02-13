From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cljstyle: init at 0.17.642
Date: Thu, 13 Feb 2025 17:52:29 +0000
Message-ID: <381461.rc1954968285@nixpkgs.nixlore.dev>
In-Reply-To: <381461.patch.4f2c2da3956c@nixpkgs.nixlore.dev>
References: <381461@nixpkgs.nixlore.dev> <381461.patch.4f2c2da3956c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381461#discussion_r1954968285
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cljstyle/package.nix b/pkgs/by-name/cl/cljstyle/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    $out/bin/cljstyle --help
> +    $out/bin/cljstyle version | grep "cljstyle ${version}"
> +
> +    runHook postInstallCheck
> +  '';

```suggestion
  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = [ "version" ];

```
You can simply use `versionCheckHook` instead.
