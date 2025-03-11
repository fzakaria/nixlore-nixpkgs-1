From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebels-in-the-sky: init at 1.0.29
Date: Tue, 11 Mar 2025 09:28:19 +0000
Message-ID: <385836.rc1988790841@nixpkgs.nixlore.dev>
In-Reply-To: <385836.patch.35f207236894@nixpkgs.nixlore.dev>
References: <385836@nixpkgs.nixlore.dev> <385836.patch.35f207236894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385836#discussion_r1988790841
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rebels-in-the-sky/package.nix b/pkgs/by-name/re/rebels-in-the-sky/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  cargoHash = "sha256-ZRxq6/mgXZ33o1AEHnSOt4HJAI1y+F+ysVNvvbb9M28=";
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgram = "${placeholder "out"}/bin/rebels";
> +  versionCheckProgramArg = "--version";
> +  doInstallCheck = true;

```suggestion
  # Error: Operation not permitted (os error 1)
  doInstallCheck = !stdenv.hostPlatform.isDarwin;
```
