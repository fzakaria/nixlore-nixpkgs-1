From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/icingaweb2: icingacli misses class ipl\I18n\GettextTranslator
Date: Mon, 22 Sep 2025 08:57:46 +0000
Message-ID: <380864.c3317674219@nixpkgs.nixlore.dev>
In-Reply-To: <380864@nixpkgs.nixlore.dev>
References: <380864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380864#issuecomment-3317674219
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Workaround
```nix
with (import <nixpkgs> {}); writeShellScriptBin "icingacli" ''
export ICINGAWEB_LIBDIR=${stdenvNoCC.mkDerivation {
  name = "icinga-php";
  phases = [ "installPhase" ];
  installPhase = ''
mkdir -p $out
ln -s ${icingaweb2-ipl} $out/ipl
ln -s ${icingaweb2-thirdparty} $out/vendor
'';
}}
exec ${icingaweb2}/bin/icingacli "$@"
''
```
