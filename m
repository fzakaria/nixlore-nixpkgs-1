From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gqlgen: init at 0.17.63
Date: Thu, 16 Jan 2025 01:25:54 +0000
Message-ID: <374121.rc1917540258@nixpkgs.nixlore.dev>
In-Reply-To: <374121.patch.b07c183bf073@nixpkgs.nixlore.dev>
References: <374121@nixpkgs.nixlore.dev> <374121.patch.b07c183bf073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374121#discussion_r1917540258
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gq/gqlgen/package.nix b/pkgs/by-name/gq/gqlgen/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  subPackages = [ "." ];
> +
> +  env.CGO_ENABLED = 0;
> +
> +  checkFlags = [
> +    "-skip=^TestGenerate$" # skip tests that want to run `go mod tidy`
> +  ];
> +

[versionCheckHook](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook) would be a nice addition here as a quick way to make sure the binary is working

```suggestion

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  doInstallCheck = true;

  versionCheckProgramArg = "version";

```
