From: "gaerfield" <gaerfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix hash mismatch for rambox 2.4.0
Date: Mon, 14 Oct 2024 07:31:12 +0000
Message-ID: <348469.c2410278649@nixpkgs.nixlore.dev>
In-Reply-To: <348469@nixpkgs.nixlore.dev>
References: <348469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348469#issuecomment-2410278649
X-GitHub-Login: gaerfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

temporary workaround, replace:
```
{ pkgs, ... }: 
{
  home.packages = [ pkgs.rambox ];
}
```
with:
```
{ pkgs, ... }:
let
  fetchurl = _: pkgs.fetchurl {
    url = "https://github.com/ramboxapp/download/releases/download/v2.4.0/Rambox-2.4.0-linux-x64.AppImage";
    sha256 = "sha256-x9GDiSkkO0zYx/veB6xSr6/9/SW6JRTGAASlvWd/P0c=";
  };
  rambox-fixed = pkgs.rambox.override (_: { inherit fetchurl; });
in 
{
  home.packages = [ rambox-fixed ];
}
```
