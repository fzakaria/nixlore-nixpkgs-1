From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyroscope: init at 1.13.4
Date: Wed, 18 Jun 2025 03:54:26 +0000
Message-ID: <417723.rc2153582409@nixpkgs.nixlore.dev>
In-Reply-To: <417723.patch.6fb2de92136f@nixpkgs.nixlore.dev>
References: <417723@nixpkgs.nixlore.dev> <417723.patch.6fb2de92136f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417723#discussion_r2153582409
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyroscope/package.nix b/pkgs/by-name/py/pyroscope/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ];
> +
> +  # We're overriding the version in 'ldFlags', so we should check that the
> +  # derivation 'version' string is found in 'pyroscope --version'.
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
> +  versionCheckProgramArg = "--version";

this seems like the most reasonable way to select the right program to run the version check against
