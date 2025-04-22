From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.ament-package: init at 0.17.2
Date: Tue, 22 Apr 2025 23:08:28 +0000
Message-ID: <399311.c2822670450@nixpkgs.nixlore.dev>
In-Reply-To: <399311@nixpkgs.nixlore.dev>
References: <399311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399311#issuecomment-2822670450
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently, activating tests result in the following:
```sh
this derivation will be built:
  /nix/store/1bwazgdmgq5ymfq87f80q6i5iqw21lhm-python3.13-ament-package-0.17.2.drv
building '/nix/store/1bwazgdmgq5ymfq87f80q6i5iqw21lhm-python3.13-ament-package-0.17.2.drv'...
error: builder for '/nix/store/1bwazgdmgq5ymfq87f80q6i5iqw21lhm-python3.13-ament-package-0.17.2.drv' failed with exit code 5;
       last 25 log lines:
       > checking for references to /build/ in /nix/store/p5i1l7jqb58hqpyk9rwfwbwpby4v3164-python3.13-ament-package-0.17.2...
       > patching script interpreter paths in /nix/store/p5i1l7jqb58hqpyk9rwfwbwpby4v3164-python3.13-ament-package-0.17.2
       > stripping (with command strip and flags -S -p) in  /nix/store/p5i1l7jqb58hqpyk9rwfwbwpby4v3164-python3.13-ament-package-0.17.2/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/5gjgfmcx4iqfks0986k8zx1ygpv0n1rl-python3.13-ament-package-0.17.2-dist
       > checking for references to /build/ in /nix/store/5gjgfmcx4iqfks0986k8zx1ygpv0n1rl-python3.13-ament-package-0.17.2-dist...
       > patching script interpreter paths in /nix/store/5gjgfmcx4iqfks0986k8zx1ygpv0n1rl-python3.13-ament-package-0.17.2-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: ament_package
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > pytest flags: -m pytest -k not\ \(test_flake8\)
       > ============================= test session starts ==============================
       > platform linux -- Python 3.13.2, pytest-8.3.5, pluggy-1.5.0
       > rootdir: /build/source
       > configfile: pytest.ini
       > collected 1 item / 1 deselected / 0 selected                                   
       >
       > ============================ 1 deselected in 0.05s =============================
       For full logs, run:
         nix log /nix/store/1bwazgdmgq5ymfq87f80q6i5iqw21lhm-python3.13-ament-package-0.17.2.drv
```
