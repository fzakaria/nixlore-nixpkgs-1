From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats: deprecate accidental `lib.types` aliases
Date: Tue, 10 Jun 2025 20:30:50 +0000
Message-ID: <415666.c2960508139@nixpkgs.nixlore.dev>
In-Reply-To: <415666@nixpkgs.nixlore.dev>
References: <415666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415666#issuecomment-2960508139
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should deprecate every item that was accidentally added.

Looking at https://github.com/NixOS/nixpkgs/pull/166044, `javaProperties` is intentional.

Testing locally, it seems that all "unused" attrs are deprecated by this PR:

Details
```
$ nix repl
Nix 2.28.3
Type :? for help.
nix-repl> pkgs = import ./. {config.allowAliases = false;}

nix-repl> used = {
              yaml = null;
              json = null;
              toml = null;
              ini = null;
              keyValue = null;
              iniWithGlobalSection = null;
              hocon = null;
              elixirConf = null;
              text = null;
              dataclass = null;
              javaProperties = null;
              php = null;
              libconfig = null;
              nix = null;
              c = null;
              asn1 = null;
              add_parser = null;
              xml = null;
              pythonVars = null;
              lua = null;
              cdn = null;
              systemd = null;
              nrbf = null;
              yaml_1_1 = null;
              tone_stream = null;
              sndfile = null;
              png = null;
              passthru = null;
              native_file = null;
              local_stream = null;
              gitIni = null;
          }

nix-repl> fmt = pkgs.formats

nix-repl> builtins.intersectAttrs used fmt
{
  cdn = «lambda cdn @ /home/matt/nixpkgs/pr/pkgs/pkgs-lib/formats.nix:462:5»;
  elixirConf = «lambda elixirConf @ /home/matt/nixpkgs/pr/pkgs/pkgs-lib/formats.nix:534:5»;
  gitIni = «lambda gitIni @ /home/matt/nixpkgs/pr/pkgs/pkgs-lib/formats.nix:316:11»;
  hocon = «lambda format @ /home/matt/nixpkgs/pr/pkgs/pkgs-lib/formats/hocon/default.nix:35:5»;
  ini = «lambda ini @ /home/matt/nixpkgs/pr/pkgs/pkgs-lib/formats.nix:221:11»;
  iniWithGlobalSection = «lambda iniWithGlobalSection @ /home/matt/nixpkgs/pr/pkgs/pkgs-lib/formats.nix:260:11»;
  javaProperties = «lambda javaProperties @ /home/matt/nixpkgs/pr/pkgs/pkgs-lib/formats/java-properties/default.nix:17:5»;
  json = «lambda json @ /home/matt/nixpkgs/pr/pkgs/pkgs-lib/formats.nix:89:5»;
  keyValue = «lambda keyValue @ /home/matt/nixpkgs/pr/pkgs/pkgs-lib/formats.nix:355:5»;
  libconfig = «lambda format @ /home/matt/nixpkgs/pr/pkgs/pkgs-lib/formats/libconfig/default.nix:30:5»;
  lua = «lambda lua @ /home/matt/nixpkgs/pr/pkgs/pkgs-lib/formats.nix:737:5»;
  php = «lambda format @ /home/matt/nixpkgs/pr/pkgs/pkgs-lib/formats/php/default.nix:5:5»;
  pythonVars = «lambda pythonVars @ /home/matt/nixpkgs/pr/pkgs/pkgs-lib/formats.nix:799:5»;
  systemd = { ... };
  toml = «lambda toml @ /home/matt/nixpkgs/pr/pkgs/pkgs-lib/formats.nix:413:5»;
  xml = «lambda xml @ /home/matt/nixpkgs/pr/pkgs/pkgs-lib/formats.nix:856:5»;
  yaml = «lambda yaml_1_1 @ /home/matt/nixpkgs/pr/pkgs/pkgs-lib/formats.nix:131:5»;
  yaml_1_1 = «lambda yaml_1_1 @ /home/matt/nixpkgs/pr/pkgs/pkgs-lib/formats.nix:131:5»;
}

nix-repl> builtins.removeAttrs fmt (builtins.attrNames used)
{ }
```
Concerningly, some of the matches you had do not actually exist, although that's unrelated to this PR:
```
nix-repl> builtins.removeAttrs used (builtins.attrNames fmt)
{
  add_parser = null;
  asn1 = null;
  c = null;
  dataclass = null;
  local_stream = null;
  native_file = null;
  nix = null;
  nrbf = null;
  passthru = null;
  png = null;
  sndfile = null;
  text = null;
  tone_stream = null;
}
```
Hopefully most of those are false-positives for your regex :crossed_fingers:
