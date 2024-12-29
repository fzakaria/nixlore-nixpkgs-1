From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rwalk: init at 0.9.0
Date: Sun, 29 Dec 2024 20:37:46 +0000
Message-ID: <366586.rc1899189819@nixpkgs.nixlore.dev>
In-Reply-To: <366586.patch.ca4582d41ffb@nixpkgs.nixlore.dev>
References: <366586@nixpkgs.nixlore.dev> <366586.patch.ca4582d41ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366586#discussion_r1899189819
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rw/rwalk/package.nix b/pkgs/by-name/rw/rwalk/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      darwin.apple_sdk.frameworks.Security
> +    ];
> +
> +  env = {
> +    OPENSSL_NO_VENDOR = true;
> +  };
> +
> +  meta = {

```suggestion
  };

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;

  meta = {
```
