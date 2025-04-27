From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snander: init at 1.7.8
Date: Sun, 27 Apr 2025 05:18:24 +0000
Message-ID: <401003.rc2062292822@nixpkgs.nixlore.dev>
In-Reply-To: <401003.patch.708f6593378e@nixpkgs.nixlore.dev>
References: <401003@nixpkgs.nixlore.dev> <401003.patch.708f6593378e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401003#discussion_r2062292822
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snander/package.nix b/pkgs/by-name/sn/snander/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    "src"
> +  ];
> +
> +  installFlags = [
> +    "DESTDIR=${placeholder "out"}"
> +    "PREFIX="
> +  ];
> +

ensures binary was installed correctly, runs and is the right version
```suggestion

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "-h";

```
