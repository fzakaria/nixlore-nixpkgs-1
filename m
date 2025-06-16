From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruxguitar: init at 0.5.8
Date: Mon, 16 Jun 2025 03:44:16 +0000
Message-ID: <398425.rc2148991731@nixpkgs.nixlore.dev>
In-Reply-To: <398425.patch.94cdb1e55064@nixpkgs.nixlore.dev>
References: <398425@nixpkgs.nixlore.dev> <398425.patch.94cdb1e55064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398425#discussion_r2148991731
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruxguitar/package.nix b/pkgs/by-name/ru/ruxguitar/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  # Auto patchelf won't work because winit loads wayland shared libraries with dlopen
> +  postFixup = ''
> +    patchelf $out/bin/ruxguitar --set-rpath ${lib.makeLibraryPath finalAttrs.buildInputs}
> +  '';

It certainly works. use `runtimeDependencies` with libraries that won't be added automatically.

https://nixos.org/manual/nixpkgs/unstable/#setup-hook-autopatchelfhook
