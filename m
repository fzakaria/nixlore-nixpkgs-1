From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/espanso: provide required capabilities for espanso-wayland
Date: Tue, 04 Nov 2025 23:01:38 +0000
Message-ID: <423931.rc2492266998@nixpkgs.nixlore.dev>
In-Reply-To: <423931.patch.6267196d63a1@nixpkgs.nixlore.dev>
References: <423931@nixpkgs.nixlore.dev> <423931.patch.6267196d63a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423931#discussion_r2492266998
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -25,10 +25,33 @@ in
> [...]
> +        pkgs.espanso-wayland.overrideAttrs (old: {
> +          patchPhase =
> +            old.patchPhase or ""
> +            + ''
> +              substituteInPlace espanso/src/cli/daemon/mod.rs \
> +                  --replace-fail \
> +                    'std::env::current_exe().expect("unable to obtain espanso executable location");' \
> +                    'std::ffi::OsString::from("/run/wrappers/bin/espanso");'

```suggestion
                    'std::ffi::OsString::from("${config.security.wrapperDir}/espanso");'
```
