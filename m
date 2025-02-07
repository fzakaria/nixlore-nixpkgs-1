From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memogram: init at 0.2.2
Date: Fri, 07 Feb 2025 23:31:21 +0000
Message-ID: <379792.rc1947320919@nixpkgs.nixlore.dev>
In-Reply-To: <379792.patch.98cc4354ee8d@nixpkgs.nixlore.dev>
References: <379792@nixpkgs.nixlore.dev> <379792.patch.98cc4354ee8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379792#discussion_r1947320919
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memogram/package.nix b/pkgs/by-name/me/memogram/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  vendorHash = "sha256-BDGA7GpXS3/esBvb3+rC8ZgtER2OgBJ1bHZ6AHP/i4s=";
> +
> +  subPackages = [ "bin/memogram" ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = [ "--version" ];
> +  doInstallCheck = true;
> +

```suggestion
```
It won't work unfortunately, just drop it.
```
Executing versionCheckPhase
Did not find version 0.2.2 in the output of the command /nix/store/2hfjvdx61n0g6yp7vbpf9b6yb5mdg1af-memogram-0.2.2/bin/memogram --version
panic: failed to get config from env: invalid configuration: required environment variable "SERVER_ADDR" is not set. required environment variable "BOT_TOKEN" is not set

goroutine 1 [running]:
main.main()
        github.com/usememos/memogram/bin/memogram/main.go:13 +0x45
```
