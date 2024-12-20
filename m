From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudquery: init at 6.11.2
Date: Fri, 20 Dec 2024 10:55:01 +0000
Message-ID: <357718.rc1893795054@nixpkgs.nixlore.dev>
In-Reply-To: <357718.patch.d5a20c03aa47@nixpkgs.nixlore.dev>
References: <357718@nixpkgs.nixlore.dev> <357718.patch.d5a20c03aa47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357718#discussion_r1893795054
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  doInstallCheck = true;
> +

You can add an update script like this (make sure to import `nix-update-script` at the top of the file)

This way you can run `nix-shell maintainers/scripts/update.nix --argstr package cloudquery` which will update the `version`, `src.hash` and `vendorHash` so you don't need to manually copy hashes :)

Also version 6.12.9 is out.
```suggestion
	  passthru.updateScript = nix-update-script { };

```
