From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-cli: init at 1.0.23
Date: Fri, 20 Jun 2025 11:51:00 +0000
Message-ID: <417959.rc2158779243@nixpkgs.nixlore.dev>
In-Reply-To: <417959.patch.78e1b5423b80@nixpkgs.nixlore.dev>
References: <417959@nixpkgs.nixlore.dev> <417959.patch.78e1b5423b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417959#discussion_r2158779243
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-cli/package.nix b/pkgs/by-name/fo/foxglove-cli/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
> +  versionCheckProgramArg = "version";
> +  preVersionCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';

suggestion (non-blocking):

It seems `writableTmpDirAsHomeHook` will fit here.

```suggestion
  nativeInstallCheckInputs = [
    versionCheckHook
    writableTmpDirAsHomeHook
  ];
  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
  versionCheckProgramArg = "version";
```
