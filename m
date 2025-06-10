From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talhelper: init at 3.0.28
Date: Tue, 10 Jun 2025 06:50:12 +0000
Message-ID: <415419.rc2137052517@nixpkgs.nixlore.dev>
In-Reply-To: <415419.patch.1781d084cbf1@nixpkgs.nixlore.dev>
References: <415419@nixpkgs.nixlore.dev> <415419.patch.1781d084cbf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415419#discussion_r2137052517
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talhelper/package.nix b/pkgs/by-name/ta/talhelper/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```

https://github.com/NixOS/nixpkgs/issues/308283
