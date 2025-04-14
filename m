From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goldboot: init at 0.0.10
Date: Mon, 14 Apr 2025 03:02:53 +0000
Message-ID: <387127.rc2041338700@nixpkgs.nixlore.dev>
In-Reply-To: <387127.patch.d28aef0ba96b@nixpkgs.nixlore.dev>
References: <387127@nixpkgs.nixlore.dev> <387127.patch.d28aef0ba96b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387127#discussion_r2041338700
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldboot/package.nix b/pkgs/by-name/go/goldboot/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  doCheck = false;
> +  buildAndTestSubdir = "goldboot";
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-NF0Fj+r6qWcM4VEIm1fzveZuz6MIaG32Z+zBfSMC/t4=";
> +  doInstallCheck = true;
> +  nativeInstallCheck = [ versionCheckHook ];
> +  passthru.updateScript = nix-update-script { };

ideally the cargo stuff would be between src and nativeBuildInputs and the install check and passthru would have a space between them like this:
```
  doInstallCheck = true;
  nativeInstallCheck = [ versionCheckHook ];

  passthru.updateScript = nix-update-script { };
```
