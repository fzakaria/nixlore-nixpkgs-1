From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahoy: 2.2.0 -> 2.4.0
Date: Tue, 15 Apr 2025 15:32:55 +0000
Message-ID: <398663.rc2044921502@nixpkgs.nixlore.dev>
In-Reply-To: <398663.patch.30ac05c8b282@nixpkgs.nixlore.dev>
References: <398663@nixpkgs.nixlore.dev> <398663.patch.30ac05c8b282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398663#discussion_r2044921502
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ah/ahoy/package.nix b/pkgs/by-name/ah/ahoy/package.nix
> @@ -5,30 +5,30 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-wYsPutdO9ZkXQu4mrFV56mrJTeSFF/3oRaHO0ia7DHk=";
>    };
>  
> +  sourceRoot = "${finalAttrs.src.name}/v2";
> +
>    # vendor folder exists
>    vendorHash = null;

```suggestion

  nativeInstallCheckInputs = [
     versionCheckHook
  ];
  versionCheckProgramArg = "--version";
  doInstallCheck = true;

```
