From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_adguardhome_0.107.36_=E2=86=92_0.107.41?=
Date: Wed, 06 Dec 2023 20:11:09 +0000
Message-ID: <272355.c1843616478@nixpkgs.nixlore.dev>
In-Reply-To: <272355@nixpkgs.nixlore.dev>
References: <272355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272355#issuecomment-1843616478
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is open for quite a while #247828, to use it do this:

```nix
{ modulesPath, ... }:
let
  src = let
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "5ab55b310b9577e804ea00a8866e2b474aeeb378";
    sha256 = "sha256:1i4svz6hd5n1kkgdf7xnfzixjzky8cnckvkrz0wkpd29hivvkf04";
  in builtins.fetchTarball {
    name = "nixpkgs";
    url = "https://github.com/${owner}/${repo}/archive/${rev}.tar.gz";
    inherit sha256;
  };
in {
  disabledModules = [ "${modulesPath}/services/networking/adguardhome.nix" ];

  imports = [ "${src}/nixos/modules/services/networking/adguardhome.nix" ];

  nixpkgs.overlays = [ (_: super: { adguardhome = super.callPackage (import "${src}/pkgs/servers/adguardhome") { }; }) ];
}
```
