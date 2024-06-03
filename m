From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.netbox-documents: init at 0.7.0; python311Packages.drf-extra-fields: init at 3.7.0
Date: Mon, 03 Jun 2024 17:10:33 +0000
Message-ID: <312866.c2145727100@nixpkgs.nixlore.dev>
In-Reply-To: <312866@nixpkgs.nixlore.dev>
References: <312866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312866#issuecomment-2145727100
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed the import check doesn't work.

Result of nixpkgs-review pr 312866 run on x86_64-linux
<pre>
error: builder for '/nix/store/1rk3a1hwkhqj2i59rahhzpsrwibd0b0x-python3.12-netbox-documents-0.6.3.drv' failed with exit code 5;
       last 25 log lines:
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/gp36js8pd20cncz0p0qwk9yhvv61f1jz-python3.12-netbox-documents-0.6.3
       > checking for references to /build/ in /nix/store/gp36js8pd20cncz0p0qwk9yhvv61f1jz-python3.12-netbox-documents-0.6.3...
       > patching script interpreter paths in /nix/store/gp36js8pd20cncz0p0qwk9yhvv61f1jz-python3.12-netbox-documents-0.6.3
       > stripping (with command strip and flags -S -p) in  /nix/store/gp36js8pd20cncz0p0qwk9yhvv61f1jz-python3.12-netbox-documents-0.6.3/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/4349ds2r9g2yvz64dr1l5h7rw7gl2gi7-python3.12-netbox-documents-0.6.3-dist
       > checking for references to /build/ in /nix/store/4349ds2r9g2yvz64dr1l5h7rw7gl2gi7-python3.12-netbox-documents-0.6.3-dist...
       > patching script interpreter paths in /nix/store/4349ds2r9g2yvz64dr1l5h7rw7gl2gi7-python3.12-netbox-documents-0.6.3-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > ============================= test session starts ==============================
       > platform linux -- Python 3.12.3, pytest-8.1.1, pluggy-1.4.0
       > rootdir: /build/source
       > collected 0 items
       >
       > ============================ no tests ran in 0.01s =============================
       > /nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/1rk3a1hwkhqj2i59rahhzpsrwibd0b0x-python3.12-netbox-documents-0.6.3.drv'.
error: builder for '/nix/store/xpn91k1y0fh8z722gx49mpzvl45xwhlv-python3.11-netbox-documents-0.6.3.drv' failed with exit code 5;
       last 25 log lines:
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/7wb8zmykn03zsmrbc2abqpviwikksf4c-python3.11-netbox-documents-0.6.3
       > checking for references to /build/ in /nix/store/7wb8zmykn03zsmrbc2abqpviwikksf4c-python3.11-netbox-documents-0.6.3...
       > patching script interpreter paths in /nix/store/7wb8zmykn03zsmrbc2abqpviwikksf4c-python3.11-netbox-documents-0.6.3
       > stripping (with command strip and flags -S -p) in  /nix/store/7wb8zmykn03zsmrbc2abqpviwikksf4c-python3.11-netbox-documents-0.6.3/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/mabmwc2h146mxlr0s974zk9cmsn45d8y-python3.11-netbox-documents-0.6.3-dist
       > checking for references to /build/ in /nix/store/mabmwc2h146mxlr0s974zk9cmsn45d8y-python3.11-netbox-documents-0.6.3-dist...
       > patching script interpreter paths in /nix/store/mabmwc2h146mxlr0s974zk9cmsn45d8y-python3.11-netbox-documents-0.6.3-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > ============================= test session starts ==============================
       > platform linux -- Python 3.11.9, pytest-8.1.1, pluggy-1.4.0
       > rootdir: /build/source
       > collected 0 items
       >
       > ============================ no tests ran in 0.00s =============================
       > /nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/xpn91k1y0fh8z722gx49mpzvl45xwhlv-python3.11-netbox-documents-0.6.3.drv'.
error: 2 dependencies of derivation '/nix/store/s00zjcqgk651ywp7s2nf86hnwr55n236-review-shell.drv' failed to build
</pre>

can't really see any error in the full logs...

  4 packages failed to build:

- python311Packages.netbox-documents
- python311Packages.netbox-documents.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist

  4 packages built:

- python311Packages.drf-extra-fields
- python311Packages.drf-extra-fields.dist
- python312Packages.drf-extra-fields
- python312Packages.drf-extra-fields.dist

No idea what I did wrong, any advise?
