From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-export: init at 1.0.5
Date: Sat, 02 Aug 2025 00:02:50 +0000
Message-ID: <421159.rc2249025518@nixpkgs.nixlore.dev>
In-Reply-To: <421159.rc2249023415@nixpkgs.nixlore.dev>
References: <421159@nixpkgs.nixlore.dev> <421159.rc2249023415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421159#discussion_r2249025518
X-GitHub-Login: ryand56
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

Yeah, forgot that, thanks 👍
