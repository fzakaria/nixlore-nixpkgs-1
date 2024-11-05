From: "LeaderbotX400" <LeaderbotX400@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: linuxpy
Date: Tue, 05 Nov 2024 00:34:11 +0000
Message-ID: <353738.c2455982629@nixpkgs.nixlore.dev>
In-Reply-To: <353738@nixpkgs.nixlore.dev>
References: <353738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353738#issuecomment-2455982629
X-GitHub-Login: LeaderbotX400
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My noob attempt at packaging it
```nix
{
  pkgs ? import <nixpkgs> { },
  ...
}:
pkgs.python3Packages.buildPythonPackage rec {
  pname = "linuxpy";
  version = "0.20.0";

  src = pkgs.fetchFromGitHub {
    owner = "tiagocoutinho";
    repo = "linuxpy";
    rev = "v${version}";
    sha256 = "sha256-8gJu3WxBAVqr72Hd2UUmsWiNVrFa81Vd/fCPmO/pQcg=";
  };
}
```
