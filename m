From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-firewall-tool: fix cross-compilation
Date: Sat, 04 Jan 2025 14:45:35 +0000
Message-ID: <370712.rc1903109990@nixpkgs.nixlore.dev>
In-Reply-To: <370712.rc1902251304@nixpkgs.nixlore.dev>
References: <370712@nixpkgs.nixlore.dev> <370712.rc1902251304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370712#discussion_r1903109990
X-GitHub-Login: zimbatm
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

Pushed a fixup @jmbaur
