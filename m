From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: drop references to gtk2; pinentry-*: build dependent variant with an override instead of choosing the output
Date: Tue, 09 Jan 2024 12:59:53 +0000
Message-ID: <277221.rc1446063493@nixpkgs.nixlore.dev>
In-Reply-To: <277221.rc1438566568@nixpkgs.nixlore.dev>
References: <277221@nixpkgs.nixlore.dev> <277221.rc1438566568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277221#discussion_r1446063493
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -22,6 +22,7 @@ let
>        lib.optionalString (flag != null)
>          (lib.enableFeature (lib.elem f enabledFlavors) ("pinentry-" + flag));
>  
> +  # keep in sync with programs.gnupg.agent.pinentryFlavor

Normally, any access to `pkgs` would be disallowed but `gnupg.nix` is opting out of sandboxing because the module was already using `passthru`:

https://github.com/NixOS/nixpkgs/blob/0b3fbec39d1426331e57c0e289d20a6911218c12/nixos/modules/programs/gnupg.nix#L238-L239
