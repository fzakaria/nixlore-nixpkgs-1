From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_apache-airflow_2.7.3_=E2=86=92_2.10.5?=
Date: Thu, 20 Mar 2025 11:30:30 +0000
Message-ID: <387022.c2740080058@nixpkgs.nixlore.dev>
In-Reply-To: <387022@nixpkgs.nixlore.dev>
References: <387022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387022#issuecomment-2740080058
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an environment for the package (with a few `doCheck = false`) but now it fails to check runtime dependencies, apparently the `hatch_build.py` is not being ran and thus some providers aren't installed. Help welcomed :)
```
error: builder for '/nix/store/zck28ld2axy2zw1l1y5jdz8all8aml59-apache-airflow-2.10.5.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built apache_airflow-2.10.5-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/apache_airflow-2.10.5...OK
       > Repacking wheel as ./apache_airflow-2.10.5-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for apache_airflow-2.10.5-py3-none-any.whl
       >   - apache-airflow-providers-common-compat not installed
       >   - apache-airflow-providers-common-io not installed
       >   - apache-airflow-providers-common-sql not installed
       >   - apache-airflow-providers-fab not installed
       >   - apache-airflow-providers-ftp not installed
       >   - apache-airflow-providers-http not installed
       >   - apache-airflow-providers-imap not installed
       >   - apache-airflow-providers-smtp not installed
       >   - apache-airflow-providers-sqlite not installed
```
https://github.com/taranarmo/nixpkgs/tree/airfow-2.7.3-2.10.5
Now the code is a mess, if I succeed on building I'll clean it.
