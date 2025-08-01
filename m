From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-export: init at 1.0.5
Date: Fri, 01 Aug 2025 23:57:50 +0000
Message-ID: <421159.rc2249023415@nixpkgs.nixlore.dev>
In-Reply-To: <421159.patch.4349f8ca760b@nixpkgs.nixlore.dev>
References: <421159@nixpkgs.nixlore.dev> <421159.patch.4349f8ca760b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421159#discussion_r2249023415
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-export/package.nix b/pkgs/by-name/pr/protonmail-export/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  postInstall = ''
> +    install -Dm644 $out/bin/proton-mail-export${stdenv.hostPlatform.extensions.library} -t $out/lib
> +  '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgram = "${placeholder "out"}/bin/proton-mail-export-cli";

I think this package should probably build on Unix only?

platforms = lib.platforms.unix;
