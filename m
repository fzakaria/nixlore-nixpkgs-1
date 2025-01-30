From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonpalace: init at 0.12.0
Date: Thu, 30 Jan 2025 22:37:45 +0000
Message-ID: <376098.rc1936384222@nixpkgs.nixlore.dev>
In-Reply-To: <376098.rc1935825219@nixpkgs.nixlore.dev>
References: <376098@nixpkgs.nixlore.dev> <376098.rc1935825219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376098#discussion_r1936384222
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonpalace/package.nix b/pkgs/by-name/mo/moonpalace/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  vendorHash = "sha256-e5G+28cgUJvUpS1CX/Tinn3gDK8fNEcJi8uv9xMR+5o=";
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = [ "--version" ];
> +  doInstallCheck = true;
> +  dontVersionCheck = true; # FIXME: run `HOME='' moonpalace --version` will fail, need to be fixed

Thanks @bengsparks for the details.
In this case, it is common to use `passthru.tests.version = versionCheck { package = moonpalace; };` which gives more control.
