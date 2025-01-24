From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: forticlient
Date: Fri, 24 Jan 2025 11:12:56 +0000
Message-ID: <267158.c2612271106@nixpkgs.nixlore.dev>
In-Reply-To: <267158@nixpkgs.nixlore.dev>
References: <267158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267158#issuecomment-2612271106
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been trying to make a package for it:
```
{
  asar,
  buildNpmPackage,
  dpkg,
  fetchurl,
  stdenv,
}:

let
  pname = "FortiClient";
  version = "7.4.0.1636";

  asarSource = stdenv.mkDerivation {
    inherit pname version;

    src = fetchurl {
      url = "https://filestore.fortinet.com/forticlient/forticlient_vpn_${version}_amd64.deb";
      hash = "sha256-GX3lETXAkyMwVBBxIPVd83ILAaaHnu8V7C/IT5IXtis=";
    };

    nativeBuildInputs = [
      dpkg
      asar
    ];

    installPhase = ''
      runHook preInstall

      asar extract opt/forticlient/gui/FortiClient-linux-x64/resources/app.asar $out

      runHook postInstall
    '';
  };
in
buildNpmPackage {
  inherit pname version;

  src = asarSource;

  npmDepsHash = "sha256-XlEv4yNr74wCLVEi7q5Fyn4jifuAz7UvuPN9aQyqBG8=";
}
```
It gives some errors about
```
npm error gyp: Call to 'pkg-config --cflags libsecret-1' returned exit status 127 while in binding.gyp. while trying to load binding.gyp
```
and adding libsecret to buildInputs doesn't solve it, so will have to search some more
