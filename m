From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: introduce mkSubmoduleAttrsOption
Date: Tue, 08 Apr 2025 14:42:34 +0000
Message-ID: <396742.c2786690923@nixpkgs.nixlore.dev>
In-Reply-To: <396742@nixpkgs.nixlore.dev>
References: <396742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396742#issuecomment-2786690923
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! I think it's fair and this might indeed not have a place in nixpkgs.

> * ability to specify `description` and other relevant attributes

My impression is that the description for `attrsOf (submodule ...)` options is often no more descriptive than the name of the option, and would be fine to omit (imho). Avoiding documentation in the style of `blorp.frobnicate(); // frobnicate the blorp` would be nice.

That aside, I think it would be good to have a way to define nested submodule attrs without huge amounts of syntactic nesting or using let bindings that take the option definitions away from their parents; as an example, here's a subset of the nginx module options as formatted by nixfmt:
```nix
{
  config,
  pkgs,
  lib,
  ...
}:
let
  inherit (lib) types;
  acmeCertificates = config.security.acme.certs;
in
{
  options.services.nginx = {
    virtualHosts = lib.mkOption {
      type = types.attrsOf (
        types.submodule (
          { name, config, ... }:
          {
            options = {
              sslCertificate = lib.mkOption {
                type = types.nullOr types.path;
                default = null;
              };
              useACMEHost = lib.mkOption {
                type = types.nullOr types.str;
                default = null;
              };
            };
            config = {
              sslCertificate = lib.mkIf (config.useACMEHost != null) (
                acmeCertificates.${config.useACMEHost}.directory + "/fullchain.pem"
              );
            };
          }
        )
      );
    };
  };
}
```
There are 5 levels of indentation between `virtualHosts` and `sslCertificate`! And balancing the parentheses / terminating attr definitions correctly is a pain. Or, using `submoduleWith`:
```nix
{
  config,
  pkgs,
  lib,
  ...
}:
let
  inherit (lib) types;
  acmeCertificates = config.security.acme.certs;
in
{
  options.services.nginx = {
    virtualHosts = lib.mkOption {
      type = types.attrsOf (
        types.submoduleWith {
          modules = [
            (
              { name, config, ... }:
              {
                options = {
                  sslCertificate = lib.mkOption {
                    type = types.nullOr types.path;
                    default = null;
                  };
                  useACMEHost = lib.mkOption {
                    type = types.nullOr types.str;
                    default = null;
                  };
                };
                config = {
                  sslCertificate = lib.mkIf (config.useACMEHost != null) (
                    acmeCertificates.${config.useACMEHost}.directory + "/fullchain.pem"
                  );
                };
              }
            )
          ];
        }
      );
    };
  };
}
```
That's 7 levels!

Would you agree that that's a problem, or is this is a case of "skill issue, just use `let`"?

A slightly tangential thought I've had is that it would be nice to have a shared "types library" that can be extended and referenced by any module; that's somewhat similar to "use `let`" but leaves much less of a bitter aftertaste for me, especially since it could get rid of the antipattern of `import ../web-servers/nginx/vhost-options.nix` that we currently have in a bunch of modules and the resulting messy options reference (see also https://github.com/NixOS/nixpkgs/issues/313412; I think it could be valuable to reexpose the <del>options</del> submodule in a "client module", to avoid assumptions about what the resulting vhost will be called, but generating duplicate docs for the options is definitely undesirable).
