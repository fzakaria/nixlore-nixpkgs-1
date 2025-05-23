From: "guilledk" <guilledk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: `enableDebug` optional argument to CPython to enable `"--with-pydebug"` during build
Date: Fri, 23 May 2025 00:02:49 +0000
Message-ID: <409943.c2902889586@nixpkgs.nixlore.dev>
In-Reply-To: <409943@nixpkgs.nixlore.dev>
References: <409943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409943#issuecomment-2902889586
X-GitHub-Login: guilledk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a simple test for each of the new  `python3XXDebug` packages:

`nix-build --attr pkgs.python3.passthru.tests -I nixpkgs=.`

```
  # enableDebug tests
  debugEnabledTests =
    {
      check-debug-310 = runCommand "check-sys-debug-310" { } ''
        ${pkgs.python310Debug.interpreter} -c "import sys; assert hasattr(sys, 'gettotalrefcount')" > $out
      '';

      check-debug-311 = runCommand "check-sys-debug-311" { } ''
        ${pkgs.python311Debug.interpreter} -c "import sys; assert hasattr(sys, 'gettotalrefcount')" > $out
      '';

      check-debug-312 = runCommand "check-sys-debug-312" { } ''
        ${pkgs.python312Debug.interpreter} -c "import sys; assert hasattr(sys, 'gettotalrefcount')" > $out
      '';

      check-debug-313 = runCommand "check-sys-debug-313" { } ''
        ${pkgs.python313Debug.interpreter} -c "import sys; assert hasattr(sys, 'gettotalrefcount')" > $out
      '';

      check-debug-314 = runCommand "check-sys-debug-314" { } ''
        ${pkgs.python314Debug.interpreter} -c "import sys; assert hasattr(sys, 'gettotalrefcount')" > $out
      '';

      check-debug = runCommand "check-sys-debug" { } ''
        ${pkgs.python3Debug.interpreter} -c "import sys; assert hasattr(sys, 'gettotalrefcount')" > $out
      '';
    };
```

Seems to be passing in my system, also verified test makes sense by switching to the debug-less package and verifying the assertion error made `nix-build` barf.
