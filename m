From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Sat, 28 Dec 2024 02:50:15 +0000
Message-ID: <368404.rc1898780040@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898779288@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898779288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898780040
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +    versionCheckHook
> +  ];
> +
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  passthru = {
> +    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
> +      nixos = nixosTests.terminal-emulators.ghostty;

No, actually I forgot to take this out after testing. `nix run .#nixosTests.terminal-emulators.ghostty` fails and I don't want to hold this PR up much longer trying to figure out why.
