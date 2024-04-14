From: "fccapria" <fccapria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sandbar
Date: Sun, 14 Apr 2024 10:28:10 +0000
Message-ID: <303806.c2054000146@nixpkgs.nixlore.dev>
In-Reply-To: <303806@nixpkgs.nixlore.dev>
References: <303806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303806#issuecomment-2054000146
X-GitHub-Login: fccapria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
{ 
  lib,
  stdenv,
  fetchFromGitHub,
  pixman,
  fcft,
  pkg-config,
  wayland-protocols,
  wayland-scanner
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "sandbar";
  version = "v0.1";

  src = fetchFromGitHub {
    owner = "kolunmi";
    repo = "sandbar";
    rev = finalAttrs.version;
    hash = "sha256-uG+/e75s/OQtEotR+8aXTEjW6p3oJM8btuRNgUVmIiQ=";
  };

  nativeBuildInput = [
    pkg-config
    wayland-protocols
    wayland-scanner
  ];
  
  buildInput = [ pixman fcft ];
#  buildPhase = '' make '';
#  installPhase = '' make install '';
```
This is the code without meta
