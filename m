From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upcloud-cli: init at 3.14.0
Date: Thu, 09 Jan 2025 22:56:38 +0000
Message-ID: <368124.rc1909561554@nixpkgs.nixlore.dev>
In-Reply-To: <368124.patch.438a86097ab7@nixpkgs.nixlore.dev>
References: <368124@nixpkgs.nixlore.dev> <368124.patch.438a86097ab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368124#discussion_r1909561554
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upcloud-cli/package.nix b/pkgs/by-name/up/upcloud-cli/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "upcloud-cli";
> +    tag = "v${version}";
> +    hash = "sha256-0hXqqLqZLX9zkRk6/sOh3/w+v5piuAV1277Nk6w1i6s=";
> +  };
> +
> +  vendorHash = "sha256-Sl9D8PyqWfTBrPsVxJtLmU3Qxe5f3kpwd5Oi+5YZ4oo=";
> +
> +  meta = {

```suggestion
  vendorHash = "sha256-Sl9D8PyqWfTBrPsVxJtLmU3Qxe5f3kpwd5Oi+5YZ4oo=";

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
Can you check if this works please ?
