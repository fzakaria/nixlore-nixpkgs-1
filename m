From: "ohAitch" <ohAitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: Fix test in writing-nixos-tests.section.md
Date: Mon, 11 Mar 2024 22:13:58 +0000
Message-ID: <294902.c1989538827@nixpkgs.nixlore.dev>
In-Reply-To: <294902@nixpkgs.nixlore.dev>
References: <294902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294902#issuecomment-1989538827
X-GitHub-Login: ohAitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I think it's supposed to be a `nixos/tests/foo.nix` file

which is callable by something like
```nix
let
  nixpkgs = builtins.fetchTarball "https://github.com/nixOS/nixpkgs/archive/22.05.tar.gz";
  pkgs = import nixpkgs {};
in
  nixpkgs.runTest {
   extraPythonPackages = p: [ p.numpy ];
   
    nodes = { };
  
    # Type checking on extra packages doesn't work yet
    skipTypeCheck = true;
  
    testScript = ''
      import numpy as np
      assert str(np.zeros(4)) == "array([0., 0., 0., 0.])"  # or is it "[0. 0. 0. 0.]"
    '';
  }
```
(or well, `nixpkgs.runTest ./foo.nix`, but for the self-contained example)
