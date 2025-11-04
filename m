From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/espanso: provide required capabilities for espanso-wayland
Date: Tue, 04 Nov 2025 22:45:42 +0000
Message-ID: <423931.rc2492241409@nixpkgs.nixlore.dev>
In-Reply-To: <423931.rc2492237542@nixpkgs.nixlore.dev>
References: <423931@nixpkgs.nixlore.dev> <423931.rc2492237542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423931#discussion_r2492241409
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -25,10 +25,33 @@ in
> [...]
> +      owner = "root";
> +      group = "root";
> +      source = lib.getExe (
> +        pkgs.espanso-wayland.overrideAttrs (old: {
> +          patchPhase =
> +            old.patchPhase or ""
> +            + ''
> +              substituteInPlace espanso/src/cli/daemon/mod.rs \

Even better, the flag could be the path to the exe, e.g.

```nix
{ ..., securityWrapperPath ? null }:
stdenv.mkDerivation {
  ...

  postPatch = lib.optionalString securityWrapperPath != "" ''
    substituteInPlace espanso/src/cli/daemon/mod.rs \
      --replace-fail \
        'std::env::current_exe().expect("unable to obtain espanso executable location");' \
        'std::ffi::OsString::from("${securityWrapperPath}");'
  '';

  ...
}
