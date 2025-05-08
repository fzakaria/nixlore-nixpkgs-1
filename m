From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsr: init at 0.2.0; maintainers: add ddogfoodd
Date: Thu, 08 May 2025 18:44:51 +0000
Message-ID: <405312.rc2080285877@nixpkgs.nixlore.dev>
In-Reply-To: <405312.patch.10daba1cf160@nixpkgs.nixlore.dev>
References: <405312@nixpkgs.nixlore.dev> <405312.patch.10daba1cf160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405312#discussion_r2080285877
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsr/package.nix b/pkgs/by-name/ls/lsr/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  postPatch = ''
> +    ln -s ${callPackage ./deps.nix { }} $ZIG_GLOBAL_CACHE_DIR/p
> +  '';
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    zig.hook
> +  ];

A good idea to add a [versionCheckHook](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook) since there are no test that run in the checkPhase
