From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lips: init at 1.0.0-beta.20
Date: Fri, 10 Jan 2025 07:34:31 +0000
Message-ID: <369206.rc1909940008@nixpkgs.nixlore.dev>
In-Reply-To: <369206.patch.06077372e863@nixpkgs.nixlore.dev>
References: <369206@nixpkgs.nixlore.dev> <369206.patch.06077372e863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369206#discussion_r1909940008
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lips/package.nix b/pkgs/by-name/li/lips/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  dontNpmBuild = true;
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  meta = {

```suggestion
  ];

  passthru = {
    updateScript = nix-update-script {};
  };

  meta = {
```
