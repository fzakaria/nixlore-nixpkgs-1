From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waymore: init at 4.7
Date: Tue, 24 Dec 2024 15:39:22 +0000
Message-ID: <366822.rc1896834423@nixpkgs.nixlore.dev>
In-Reply-To: <366822.rc1896700684@nixpkgs.nixlore.dev>
References: <366822@nixpkgs.nixlore.dev> <366822.rc1896700684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366822#discussion_r1896834423
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waymore/package.nix b/pkgs/by-name/wa/waymore/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  doInstallCheck = true;
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  versionCheckProgramArg = [ "--version" ];

Oh ok, in this case, you could instead use `passthru.tests.version = testers.testVersion { ... };` with the `version = "v${version}";` parameter.
