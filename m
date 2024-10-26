From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-agent: init at 0.18.0
Date: Sat, 26 Oct 2024 08:49:14 +0000
Message-ID: <351321.rc1817718521@nixpkgs.nixlore.dev>
In-Reply-To: <351321.patch.5af3612ee5ec@nixpkgs.nixlore.dev>
References: <351321@nixpkgs.nixlore.dev> <351321.patch.5af3612ee5ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351321#discussion_r1817718521
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-agent/package.nix b/pkgs/by-name/ta/tabby-agent/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-WBhkrgLTTR5f8ZVmUfzMbFw/6jIGoLcUspHCsNpOxx4=";
> +  };
> +

```suggestion
  };
  
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;

```
