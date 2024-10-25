From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.3.32 -> 0.3.35
Date: Fri, 25 Oct 2024 06:55:21 +0000
Message-ID: <351022.c2437025258@nixpkgs.nixlore.dev>
In-Reply-To: <351022@nixpkgs.nixlore.dev>
References: <351022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351022#issuecomment-2437025258
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current issues:

- https://github.com/NixOS/nixpkgs/issues/351102

  ```
  Executing pythonRuntimeDepsCheck
  Checking runtime dependencies for pymilvus-2.4.7-py3-none-any.whl
    - milvus-lite not installed
  error: builder for '/nix/store/1c5n1l8gprv0cscianwfhc4mrsq330y8-python3.11-pymilvus-2.4.7.drv' failed with exit code 1;
         last 10 log lines:
         > Finished creating a wheel...
         > /build/source/dist /build/source
         > Unpacking to: unpacked/pymilvus-2.4.7...OK
         > Repacking wheel as ./pymilvus-2.4.7-py3-none-any.whl...OK
         > /build/source
         > Finished executing pypaBuildPhase
         > Running phase: pythonRuntimeDepsCheckHook
         > Executing pythonRuntimeDepsCheck
         > Checking runtime dependencies for pymilvus-2.4.7-py3-none-any.whl
         >   - milvus-lite not installed
         For full logs, run 'nix-store -l /nix/store/1c5n1l8gprv0cscianwfhc4mrsq330y8-python3.11-pymilvus-2.4.7.drv'.
  ```
- https://github.com/NixOS/nixpkgs/pull/351110

  ```
  Running phase: installPhase
  Executing pypaInstallPhase
    - lark~=1.1.8 not satisfied by version 1.2.2
  error: builder for '/nix/store/354nr2b220bnwyzl5yky9d47n21pax24-python3.11-rtfde-0.1.2.drv' failed with exit code 1;
         last 10 log lines:
         > adding 'RTFDE-0.1.2.dist-info/top_level.txt'
         > adding 'RTFDE-0.1.2.dist-info/RECORD'
         > removing build/bdist.linux-x86_64/wheel
         > Successfully built RTFDE-0.1.2-py3-none-any.whl
         > Finished creating a wheel...
         > Finished executing pypaBuildPhase
         > Running phase: pythonRuntimeDepsCheckHook
         > Executing pythonRuntimeDepsCheck
         > Checking runtime dependencies for RTFDE-0.1.2-py3-none-any.whl
         >   - lark~=1.1.8 not satisfied by version 1.2.2
         For full logs, run 'nix-store -l /nix/store/354nr2b220bnwyzl5yky9d47n21pax24-python3.11-rtfde-0.1.2.drv'.
  error: 1 dependencies of derivation '/nix/store/3rfrz0cfp1ca3a7x0pbpmjr82a1az03g-python3.11-extract-msg-0.50.1.drv' failed to build
  Finished executing pythonRuntimeDepsCheck
  ```
- https://github.com/NixOS/nixpkgs/pull/351113

  ```
  Running phase: patchPhase
  applying patch /nix/store/gc785a9ywz0sp98bwc3v6m6yaidz6rwg-reportlab-compat.patch
  patching file xhtml2pdf/context.py
  Hunk #1 FAILED at 27.
  1 out of 1 hunk FAILED -- saving rejects to file xhtml2pdf/context.py.rej
  error: builder for '/nix/store/911dsaprcxk7k5rvkq09bjbyvpwh3141-python3.11-xhtml2pdf-0.2.16.drv' failed with exit code 1;
         last 10 log lines:
         > Using pytestCheckPhase
         > Running phase: unpackPhase
         > unpacking source archive /nix/store/50hwyd4991mjd1rz9nlisfksvzizl2qq-source
         > source root is source
         > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/xhtml2pdf/xhtml2pdf_reportlab.py
         > Running phase: patchPhase
         > applying patch /nix/store/gc785a9ywz0sp98bwc3v6m6yaidz6rwg-reportlab-compat.patch
         > patching file xhtml2pdf/context.py
         > Hunk #1 FAILED at 27.
         > 1 out of 1 hunk FAILED -- saving rejects to file xhtml2pdf/context.py.rej
         For full logs, run 'nix-store -l /nix/store/911dsaprcxk7k5rvkq09bjbyvpwh3141-python3.11-xhtml2pdf-0.2.16.drv'.
  * Getting build dependencies for wheel...
  * Getting build dependencies for wheel...
  running egg_info
  ```
- https://github.com/NixOS/nixpkgs/pull/351941
- https://github.com/NixOS/nixpkgs/pull/351959
