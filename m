From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rogcat: init at 0.4.7
Date: Sat, 23 Nov 2024 09:15:58 +0000
Message-ID: <357615.rc1855156318@nixpkgs.nixlore.dev>
In-Reply-To: <357615.patch.5904f8766b88@nixpkgs.nixlore.dev>
References: <357615@nixpkgs.nixlore.dev> <357615.patch.5904f8766b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357615#discussion_r1855156318
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rogcat/package.nix b/pkgs/by-name/ro/rogcat/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    versionCheckHook
> +  ];
> +
> +  buildInputs = [
> +    libudev-zero
> +  ];
> +
> +  versionCheckProgramArg = [ "--version" ];

```suggestion
  doInstallCheck = true;
  
  nativeInstallCheckInputs = [
    versionCheckHook
  ];

  versionCheckProgramArg = [ "--version" ];
```

versionCheckHook does not run currently. See ofborg
