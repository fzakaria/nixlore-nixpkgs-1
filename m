From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regolith: init at 1.5.1
Date: Sun, 19 Jan 2025 13:22:11 +0000
Message-ID: <374961.rc1921553068@nixpkgs.nixlore.dev>
In-Reply-To: <374961.patch.e48e51ee81b3@nixpkgs.nixlore.dev>
References: <374961@nixpkgs.nixlore.dev> <374961.patch.e48e51ee81b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374961#discussion_r1921553068
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regolith/package.nix b/pkgs/by-name/re/regolith/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  vendorHash = "sha256-+4J4Z7lhbAphi6WUEJN9pzNXf6ROUKqN4NdKI2sQSW0=";
> +
> +  ldflags = [
> +    "-X main.buildSource=nix"
> +    "-X main.version=${version}"
> +  ];
> +

```suggestion

  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "--version";
  doInstallCheck = true;

```
