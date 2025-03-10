From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-streamdeck: init at 0.9.0
Date: Mon, 10 Mar 2025 12:43:18 +0000
Message-ID: <371284.rc1987212408@nixpkgs.nixlore.dev>
In-Reply-To: <371284.patch.fd244e3adf74@nixpkgs.nixlore.dev>
References: <371284@nixpkgs.nixlore.dev> <371284.patch.fd244e3adf74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371284#discussion_r1987212408
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-streamdeck/package.nix b/pkgs/by-name/ru/rust-streamdeck/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${builtins.placeholder "out"}/bin/${meta.mainProgram}";
> +
> +  postInstall = ''
> +    mkdir -p $out/lib/udev/rules.d
> +    cp $src/40-streamdeck.rules $out/lib/udev/rules.d/

```suggestion
    install -Dm444 40-streamdeck.rules -t $out/lib/udev/rules.d/
```
