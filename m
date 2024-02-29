From: "lomenzel" <lomenzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: JanAI
Date: Thu, 29 Feb 2024 13:36:35 +0000
Message-ID: <292319.c1971161151@nixpkgs.nixlore.dev>
In-Reply-To: <292319@nixpkgs.nixlore.dev>
References: <292319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292319#issuecomment-1971161151
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i dont know how to build from source or how to add a package to this repo, but locally on my device,
```
{ pkgs ? import <nixpkgs> {} }:

let
  appimageTools = pkgs.appimageTools;
in

appimageTools.wrapType2 {
  name = "jan";  # Specify the name of the resulting image
  src = pkgs.fetchurl {  # Fetch the AppImage file
    url = "https://github.com/janhq/jan/releases/download/v0.4.7/jan-linux-x86_64-0.4.7.AppImage";
    sha256 = "sha256-Mn7rIBEf46JbNof8h3z66TGdGKnb0FGMJc46JncA0KM=";
  };
  extraPkgs = pkgs: with pkgs; [ ];  # Additional packages to include (if needed)
}
```
that works fine
