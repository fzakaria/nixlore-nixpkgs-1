From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.custom-command-list: patch hardcoded path to bash
Date: Wed, 04 Dec 2024 01:11:56 +0000
Message-ID: <361607.rc1868562307@nixpkgs.nixlore.dev>
In-Reply-To: <361607.patch.3b473a492dde@nixpkgs.nixlore.dev>
References: <361607@nixpkgs.nixlore.dev> <361607.patch.3b473a492dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361607#discussion_r1868562307
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -166,4 +167,11 @@ super: lib.trivial.pipe super [
>          --replace "GLib.build_filenamev([GLib.DIR_SEPARATOR_S, 'usr', 'share', 'touchegg', 'touchegg.conf'])" "'${touchegg}/share/touchegg/touchegg.conf'"
>      '';
>    }))
> +
> +  (patchExtension "custom-command-list@storageb.github.com" (old: {
> +    postPatch = ''
> +        substituteInPlace "extension.js" \
> +          --replace "/bin/bash" "${bash}/bin/bash"

`--replace-fail` is deprecated, please use `--replace`.
Also this would still break silently if they switch to e.g.  `/usr/bin/bash` so please include more context to the search pattern (e.g. quotes).
