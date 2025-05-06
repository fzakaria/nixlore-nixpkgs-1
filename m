From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud-desktop: init at 1.0.0
Date: Tue, 06 May 2025 18:51:41 +0000
Message-ID: <401584.rc2076069058@nixpkgs.nixlore.dev>
In-Reply-To: <401584.rc2061544583@nixpkgs.nixlore.dev>
References: <401584@nixpkgs.nixlore.dev> <401584.rc2061544583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401584#discussion_r2076069058
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +
> +  strictDeps = true;
> +  wrapGApps = false;
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/opencloudcmd";
> +  versionCheckProgramArg = "--version";

although the programArg is not needed I think it's still good to keep for clarity if someone else decides to read this package
