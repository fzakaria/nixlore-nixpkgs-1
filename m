From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: 0.10.4 -> 0.10.6
Date: Mon, 10 Feb 2025 07:37:08 +0000
Message-ID: <380763.rc1948523555@nixpkgs.nixlore.dev>
In-Reply-To: <380763.rc1948369165@nixpkgs.nixlore.dev>
References: <380763@nixpkgs.nixlore.dev> <380763.rc1948369165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380763#discussion_r1948523555
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -1,24 +1,36 @@
> [...]
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgram = "${placeholder "out"}/bin/tv";
> +  versionCheckProgramArg = [ "--version" ];
> +  # Fails on darwin with 'Error: Operation not permitted (os error 1)'
> +  doInstallCheck = !stdenv.hostPlatform.isDarwin;

I can remove it if you'd like.
The advantage is that it runs at build time and is thus harder to miss.
People rarely remember to build the `.passthru.tests` attribute.
