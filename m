From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] httpyac: init at 6.16.6
Date: Mon, 03 Feb 2025 12:34:06 +0000
Message-ID: <379077.rc1939304577@nixpkgs.nixlore.dev>
In-Reply-To: <379077.patch.0134964957b9@nixpkgs.nixlore.dev>
References: <379077@nixpkgs.nixlore.dev> <379077.patch.0134964957b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379077#discussion_r1939304577
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httpyac/package.nix b/pkgs/by-name/ht/httpyac/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "httpyac";
> +    tag = version;
> +    hash = "sha256-JsrGoUZKo5/qjH+GKm5FBY19NE6KN7NhLpPvM8Cw97U=";
> +  };
> +
> +  npmDepsHash = "sha256-08RJ1lLIaTXi3JHGIFR44GbEqOGez7+VFQGlejZqgAI=";
> +
> +  meta = {

```suggestion
  npmDepsHash = "sha256-08RJ1lLIaTXi3JHGIFR44GbEqOGez7+VFQGlejZqgAI=";

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;

  passthru = {
    updateScript = nix-update-script { };
  };

  meta = {
```
