From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexyl: 0.15.0 -> 0.16.0
Date: Tue, 31 Dec 2024 09:36:54 +0000
Message-ID: <368561.rc1900014583@nixpkgs.nixlore.dev>
In-Reply-To: <368561.patch.b3b8557fa095@nixpkgs.nixlore.dev>
References: <368561@nixpkgs.nixlore.dev> <368561.patch.b3b8557fa095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368561#discussion_r1900014583
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexyl/package.nix b/pkgs/by-name/he/hexyl/package.nix
> @@ -2,20 +2,25 @@
> [...]
> -  cargoHash = "sha256-QaOp7dCXfkIpxAJ+J+Pt9op3uj+LYoYvR78BmHBgnqE=";
> +  cargoHash = "sha256-nfz5tpqJSPJvYDvzsl0tQHv0olLOi1d1PTo3lFDmIkI=";
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgramArg = [ "--version" ];
>  
>    meta = {

```suggestion

  passthru = {
    updateScript = nix-update-script { };
  };

  meta = {
```
