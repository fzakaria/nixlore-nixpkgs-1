From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nautilus: Add NixOS module and pass extensions thru wrapper
Date: Fri, 14 Jun 2024 08:26:12 +0000
Message-ID: <319535.rc1639468000@nixpkgs.nixlore.dev>
In-Reply-To: <319535.rc1638317958@nixpkgs.nixlore.dev>
References: <319535@nixpkgs.nixlore.dev> <319535.rc1638317958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319535#discussion_r1639468000
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -18,7 +18,7 @@
>  
>  ## Backward Incompatibilities {#sec-release-24.11-incompatibilities}
>  
> -- `gnome.nautilus` was renamed to `nautilus` and is now expected to be managed through [](#opt-programs.nautilus.enable) NixOS option.
> +- `gnome.nautilus` was renamed to `nautilus` and is now expected to be managed through [](#opt-programs.nautilus.enable) NixOS option. Additionally, binary Nautilus extensions will no longer be picked up from [](#opt-environment.systemPackages), they need to be installed through [](#opt-programs.nautilus.extensions). (This does not apply to `nautilus-python` scripts, which should be installed through as before.)

Except for the `NAUTILUS_4_EXTENSIONS_DIR` and the GSettings behaviour, yes.

- The environment variable, I do not want to expose.
- The GSettings behaviour is not extension specific, and the whole section needs rewrite anyway.
  - We need to mention dconf NixOS module
  - Ideally remove GSettings overrides and/or implement GSettings module based on the dconf one
  - Mention that we do not install GSettings globally as you mention (I have to keep linking people to https://github.com/NixOS/nixpkgs/issues/33277)
