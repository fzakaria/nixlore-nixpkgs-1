From: "tljuniper" <tljuniper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: Fix test in writing-nixos-tests.section.md
Date: Tue, 12 Mar 2024 06:57:02 +0000
Message-ID: <294902.c1990906179@nixpkgs.nixlore.dev>
In-Reply-To: <294902@nixpkgs.nixlore.dev>
References: <294902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294902#issuecomment-1990906179
X-GitHub-Login: tljuniper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you can use it like the tests in `nixos/tests/foo.nix`. (I tend to just replace the contents of `login.nix` for quick tests, then you can run them with `nix-build -A nixosTests.login`.)

I agree that the parens don't make sense the way they are now. It worked before the numpy change because apparently `assert str(True)` succeeds while `assert str(False)` fails. The simplified string with the adapted parens and without the `array` works for me on the current master:

```nix
import ./make-test-python.nix ({ pkgs, latestKernel ? false, ... }:

  {
    name = "packages-example";
    extraPythonPackages = p: [ p.numpy ];

    nodes = { };

    # Type checking on extra packages doesn't work yet
    skipTypeCheck = true;

    testScript = ''
      import numpy as np
      assert str(np.zeros(4)) == "[0. 0. 0. 0.]"
    '';
  })
```
