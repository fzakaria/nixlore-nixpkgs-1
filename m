From: "Golbinex" <Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: reverse_ssh
Date: Tue, 20 May 2025 10:46:10 +0000
Message-ID: <384404.c2893882577@nixpkgs.nixlore.dev>
In-Reply-To: <384404@nixpkgs.nixlore.dev>
References: <384404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384404#issuecomment-2893882577
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the package.nix
I'm not sure if this can be added to nixpkgs since building this requires generating SSH private key which would be public.
```
{
  lib,
  fetchFromGitHub,
  buildGoModule,
  openssh,
}:

buildGoModule rec {
  pname = "reverse_ssh";
  version = "2.6.18";
  src = fetchFromGitHub {
    owner = "NHAS";
    repo = "reverse_ssh";
    tag = "v${version}";
    hash = "sha256-bx7vCYs5yU73le9KdoQHXCjl/+iZPurAFsqs9KDHTBI=";
  };
  
  vendorHash = "sha256-4UefPo/IuMvBpJ5rsIebFRYFASPmASSj3TMeOhWrRgY=";

  nativeBuildInputs = [
    openssh
  ];
  
  doCheck = false;
  
  preBuild = ''
    mkdir -p bin
    ssh-keygen -t ed25519 -N "" -C "" -f internal/client/keys/private_key || true
    touch bin/authorized_controllee_keys
    grep -q "$$(cat internal/client/keys/private_key.pub)" bin/authorized_controllee_keys || cat internal/client/keys/private_key.pub >> bin/authorized_controllee_keys
  '';
  
  meta = with lib; {
    homepage = "https://github.com/NHAS/reverse_ssh";
    description = "SSH based reverse shell";
    maintainers = with maintainers; [
      baksa
    ];
    license = licenses.bsd3;
  };
}

```
