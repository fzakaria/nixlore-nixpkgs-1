From: "yliceee" <yliceee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sshttp
Date: Thu, 02 Nov 2023 17:17:39 +0000
Message-ID: <264652.c1791161928@nixpkgs.nixlore.dev>
In-Reply-To: <264652@nixpkgs.nixlore.dev>
References: <264652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264652#issuecomment-1791161928
X-GitHub-Login: yliceee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, here's my first draft of a working `default.nix` you can use to build this. 
```nix
{ lib, fetchFromGitHub, stdenv, autoPatchelfHook, libcap }:
stdenv.mkDerivation rec {
  name = "sshttp";
  version = "91be220338249e9c7a937c8d9790f559a9fe1a60";
  src = fetchFromGitHub {
    owner = "stealth";
    repo = name;
    rev = version;
    hash = "sha256-GzlQDlKmiAscb9CGxmSeQnu6IvIRKm7Y6dDQ+oIbuDU=";
  };
  installPhase = ''
    chmod 755 $out
  '';
  buildPhase = ''
    cd src
    make
    mkdir -p $out
    cp -r * $out
  '';
  buildInputs = [ libcap.dev ];

  meta = with lib; {
    description = "Tool to hide SSH servers behind HTTP";
    homepage = "https://github.com/stealth/sshttp";
    # REVIEW: is this right?
    license = licenses.mit;
    maintainers = with stdenv.lib.maintainers; [ ];
    platforms = [ "x86_64-linux" ];
  };
}
```
I'm waiting on my first ever PR to get some feedback, but after I do I'll make another and add this one. If anyone would like to before I get the chance that's ok too.
