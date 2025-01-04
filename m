From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-firewall-tool: fix cross-compilation
Date: Sat, 04 Jan 2025 00:32:23 +0000
Message-ID: <370712.rc1902251304@nixpkgs.nixlore.dev>
In-Reply-To: <370712.patch.d2fa4b5d460a@nixpkgs.nixlore.dev>
References: <370712@nixpkgs.nixlore.dev> <370712.patch.d2fa4b5d460a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370712#discussion_r1902251304
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-firewall-tool/package.nix b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
> @@ -6,14 +6,15 @@
> [...]
>    name = "nixos-firewall-tool";
>  
>    src = builtins.filterSource (name: _: !(lib.hasSuffix ".nix" name)) ./.;
>  
>    strictDeps = true;
>    buildInputs = [ bash ];
>    nativeBuildInputs = [ installShellFiles ];
> +  nativeCheckInputs = lib.optionals finalAttrs.doCheck [ shellcheck-minimal ];

Pretty sure the `optionals` isn't necessary here since `nativeCheckInputs` are already not included if `doCheck` is false.
