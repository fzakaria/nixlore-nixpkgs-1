From: "mplanchard" <mplanchard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2-2.13.33 failing due to urllib3 2.0
Date: Wed, 20 Dec 2023 19:11:19 +0000
Message-ID: <267864.c1865001204@nixpkgs.nixlore.dev>
In-Reply-To: <267864@nixpkgs.nixlore.dev>
References: <267864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267864#issuecomment-1865001204
X-GitHub-Login: mplanchard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked around with:

```nix
{ config, lib, pkgs, ... }:

pkgs.awscli2.overrideAttrs (oldAttrs: {
  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ pkgs.makeWrapper ];

  doCheck = false;

  # Run any postInstall steps from the original definition, and then wrap the
  # aws program with a wrapper that sets the PYTHONPATH env var to the empty
  # string
  postInstall = ''
    ${oldAttrs.postInstall}
    wrapProgram $out/bin/aws --set PYTHONPATH=
  '';
})
```
