From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_apache-airflow_2.7.3_=E2=86=92_2.10.5?=
Date: Mon, 07 Apr 2025 19:43:23 +0000
Message-ID: <387022.c2784454051@nixpkgs.nixlore.dev>
In-Reply-To: <387022@nixpkgs.nixlore.dev>
References: <387022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387022#issuecomment-2784454051
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far I have this:
```nix
          customPython = pkgs.python3.override {
            packageOverrides = pyFinal: pyPrev: {
              apache-airflow = pyPrev.toPythonModule (
                (airflow-nixpkgs.legacyPackages.${system}.apache-airflow.pythonPackages.apache-airflow.override ({
                  enabledProviders = [ "amazon" ];
                })).overridePythonAttrs
                  (old: {
                    dependencies = old.dependencies ++ [ pyFinal.flask-wtf ];
                  })
              );
            };
          };
```

But I'm getting the following error message:

```
error: builder for '/nix/store/693ip8fzq52zaywvrzmfl9sgab62mha9-python3.12-apache-airflow-2.10.5.drv' failed with exit code 1;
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
       For full logs, run:
         nix log /nix/store/693ip8fzq52zaywvrzmfl9sgab62mha9-python3.12-apache-airflow-2.10.5.drv
error: 1 dependencies of derivation '/nix/store/gnv8hkvgxcgijb5844jqhis33bawq00r-python3-3.12.9-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iyv9lrzj1qgs0sbkk7qlci9p3h5sj2ry-nix-shell-env.drv' failed to build
```
