From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: perfmode
Date: Sun, 05 Jan 2025 03:38:47 +0000
Message-ID: <370648.c2571488684@nixpkgs.nixlore.dev>
In-Reply-To: <370648@nixpkgs.nixlore.dev>
References: <370648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370648#issuecomment-2571488684
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  lib,
  stdenv,
  fetchFromGitHub
}:
stdenv.mkDerivation (finalAttrs: {
  name = "perfmode";
  version = "3.4.1";

  src = fetchFromGitHub {
    owner = "icebarf";
    repo = "perfmode";
    tag = finalAttrs.version;
    hash = "sha256-MEo7ZCkuN1Bbv7fNb0OGpc7auHBhIE0PcketWWCEETk=";
  };

  makeFlags = [ "PREFIX=${placeholder "out"}"];

  meta = {
    description = "Fan/Performance Control for ASUS TUF Gaming laptops";
    license = lib.licenses.gpl3Only;
    mainProgram = "perfmode"
  };
})
```
Here is a starter derivation, I cannot test it as my ASUS laptop died 4 months ago :sweat_smile:
