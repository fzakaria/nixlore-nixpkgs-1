From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pakku at v1.0.0
Date: Fri, 28 Mar 2025 21:39:47 +0000
Message-ID: <393897.rc2019448311@nixpkgs.nixlore.dev>
In-Reply-To: <393897.patch.1da83cdcfdd8@nixpkgs.nixlore.dev>
References: <393897@nixpkgs.nixlore.dev> <393897.patch.1da83cdcfdd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393897#discussion_r2019448311
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pakku/package.nix b/pkgs/by-name/pa/pakku/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  postInstall = ''
> +    installShellCompletion --cmd pakku \
> +      --bash <($out/bin/pakku --generate-completion=bash) \
> +      --fish <($out/bin/pakku --generate-completion=fish) \
> +      --zsh <($out/bin/pakku --generate-completion=zsh)
> +  '';
> +

```suggestion

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];

  passthru.updateScript = nix-update-script { };

```
