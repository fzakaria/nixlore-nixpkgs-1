From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lux-cli: init at 0.3.14, luaPackages.lux-lua: init at 0.1.0
Date: Mon, 05 May 2025 16:23:27 +0000
Message-ID: <404226.rc2073762959@nixpkgs.nixlore.dev>
In-Reply-To: <404226.rc2072732271@nixpkgs.nixlore.dev>
References: <404226@nixpkgs.nixlore.dev> <404226.rc2072732271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404226#discussion_r2073762959
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  buildAndTestSubdir = "lux-cli";
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-duyaLqwiprrGATTA9ZmvzNaOhnrq1EdlCNobBUCFYUc=";
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "--version";

I think the main reason for using `meta.mainProgram` is that it propagates when a user overrides the package.

That might not be so important for a passthru test, but I think it matters here? 
version check attributes are new to me.
