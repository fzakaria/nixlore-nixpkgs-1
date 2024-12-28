From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireguard-networkd: fix loading pre shared keys for peers without a custom name
Date: Sat, 28 Dec 2024 16:01:27 +0000
Message-ID: <368684.rc1898946235@nixpkgs.nixlore.dev>
In-Reply-To: <368684.patch.c1eb3b68f8fd@nixpkgs.nixlore.dev>
References: <368684@nixpkgs.nixlore.dev> <368684.patch.c1eb3b68f8fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368684#discussion_r1898946235
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard-networkd.nix b/nixos/modules/services/networking/wireguard-networkd.nix
> @@ -22,14 +22,16 @@ let
> [...]
> -  inherit (lib.strings) hasInfix;
> +  inherit (lib.strings) hasInfix replaceStrings;
>    inherit (lib.trivial) flip pipe;
>  
>    removeNulls = filterAttrs (_: v: v != null);
>  
> -  privateKeyCredential = interfaceName: "wireguard-${interfaceName}-private-key";
> +  escapeCredentialName = input: replaceStrings [ "\\" ] [ "_" ] input;

I was curious about the escaping requirements for credentials. `systemd.exec(5)` says:

> The ID must be a short ASCII string suitable as filename in the filesystem

A filename can contain a backslash `\` so it's not clear to me why this escaping is required. I ask for two reasons:

1. I'm wondering if this points to an upstream systemd bug handling the credential names.
2. It would be nice (if possible) to use functions like `escapeSystemdPath` instead of the custom replacement in `wireguard.nix` (but we need some sense of what escaping is required).

I don't think tracking this down is a blocker for merging, but maybe we should add a comment that this is a workaround for a bug elsewhere.
