From: "repomaa" <repomaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnote: missing shell completions for dnote-cli
Date: Thu, 13 Feb 2025 13:52:29 +0000
Message-ID: <381761.c2656665475@nixpkgs.nixlore.dev>
In-Reply-To: <381761@nixpkgs.nixlore.dev>
References: <381761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381761#issuecomment-2656665475
X-GitHub-Login: repomaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i realize that the path would still have to be added to fpath. currently i made a home-manager module:

```nix
{ inputs, lib, pkgs, config, ... }:
let
  completion = pkgs.stdenv.mkDerivation {
    name = "dnote-completion";
    phases = [ "unpackPhase" "installPhase" ];
    src = inputs.dnote;
    installPhase = ''
      mkdir -p $out/lib/dnote/zsh-completion/completions
      cp pkg/cli/dnote-completion.zsh $out/lib/dnote/zsh-completion/completions/_dnote
    '';
  };
  client = pkgs.stdenv.mkDerivation {
    name = "dnote-client";
    phases = [ "installPhase" ];
    installPhase = ''
      mkdir -p $out/bin
      cp ${unstablePkgs.dnote}/bin/dnote-cli $out/bin/dnote
    '';
  };
  cfg = config.programs.dnote;
  unstablePkgs = inputs.nixpkgs-unstable.legacyPackages.${pkgs.system};
in
{
  options.programs.dnote = {
    enable = pkgs.lib.mkEnableOption "Enable dnote";
  };

  config = lib.mkIf cfg.enable {
    home.packages = [ client ];
    home.shellAliases.dn = "dnote";
    programs.zsh.initExtra = ''
      fpath=(${completion}/lib/dnote/zsh-completion/completions $fpath)
    '';
  };
}
```
