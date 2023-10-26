From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rebuildable system & appliance
Date: Thu, 26 Oct 2023 12:40:21 +0000
Message-ID: <263462.rc1373104845@nixpkgs.nixlore.dev>
In-Reply-To: <263462.rc1372855901@nixpkgs.nixlore.dev>
References: <263462@nixpkgs.nixlore.dev> <263462.rc1372855901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263462#discussion_r1373104845
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activatable-system.nix b/nixos/modules/system/activation/activatable-system.nix
> @@ -22,28 +22,30 @@ let
> [...]
> -      --subst-var-by localeArchive "${config.i18n.glibcLocales}/lib/locale/locale-archive" \
> -      --subst-var-by perl "${perlWrapped}" \
> -      --subst-var-by shell "${pkgs.bash}/bin/sh" \
> -      --subst-var-by su "${pkgs.shadow.su}/bin/su" \
> -      --subst-var-by systemd "${config.systemd.package}" \
> -      --subst-var-by utillinux "${pkgs.util-linux}" \
> -      ;
> +    ${lib.optionalString config.system.rebuildable ''

`separateActivationScript` is a fairly new feature, and its name does not suggest switching.
I think it'd be ok not to support that, and perhaps provide a `separateSwitchScript` in addition.

- `separateActivationScript` is suitable for building a pre-activated immutable image without leaving the activation script around.
- `separateSwitchScript` is suitable for switching and then garbage collecting the switching tools, like some tools, or perhaps even perl, which interprets the switch script.

In such a case, `separateSwitchScript` could call `separateActivationScript`, or maybe override it to add its own binary. It wouldn't need to send its guts to the activation script module anymore.

You could implement `separateSwitchScript`, or make `system.activatableSystemBuilderCommands` an `internal` option and document that it may go away, referring to this discussion.
