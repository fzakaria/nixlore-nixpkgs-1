From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnote: init at 0.15.1
Date: Sun, 29 Dec 2024 11:04:41 +0000
Message-ID: <366799.rc1899109628@nixpkgs.nixlore.dev>
In-Reply-To: <366799.patch.73982e94c6ae@nixpkgs.nixlore.dev>
References: <366799@nixpkgs.nixlore.dev> <366799.patch.73982e94c6ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366799#discussion_r1899109628
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnote/package.nix b/pkgs/by-name/dn/dnote/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  '';
> +
> +  checkFlags = [
> +    "-p 1"
> +  ];
> +
> +  vendorHash = "sha256-4mP5z3ZVlHYhItRjkbXvcOxVm6PuZ6viL2GHqzCH9tA=";
> +

```suggestion
  vendorHash = "sha256-4mP5z3ZVlHYhItRjkbXvcOxVm6PuZ6viL2GHqzCH9tA=";

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;
  
  passthru = {
    updateScript = nix-update-script { };
  };

```
