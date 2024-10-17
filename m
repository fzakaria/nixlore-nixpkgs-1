From: "zyhe16" <zyhe16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opentelemetry-proto
Date: Thu, 17 Oct 2024 21:00:26 +0000
Message-ID: <349361.c2420565136@nixpkgs.nixlore.dev>
In-Reply-To: <349361@nixpkgs.nixlore.dev>
References: <349361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349361#issuecomment-2420565136
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue when building open-webui.
```console
error: builder for '/nix/store/7v11hlp2qcmj8180xhxf26k92nmaqc9b-python3.12-opentelemetry-proto-1.26.0.drv' failed with exit code 1;
       last 25 log lines:
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/sf1lvr2jk9l42l9z5v1hc2l05gsh8z32-source
       > source root is source/opentelemetry-proto
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/opentelemetry-proto/tests/test_proto.py
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built opentelemetry_proto-1.26.0-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for opentelemetry_proto-1.26.0-py3-none-any.whl
       >   - protobuf<5.0,>=3.19 not satisfied by version 5.28.2
       For full logs, run 'nix log /nix/store/7v11hlp2qcmj8180xhxf26k92nmaqc9b-python3.12-opentelemetry-proto-1.26.0.drv'.
error: 1 dependencies of derivation '/nix/store/lp90yd20zs72xq7yvb5gxx66rdgv5z1z-python3.12-opentelemetry-exporter-otlp-proto-grpc-1.26.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4vk7r0crdagckhrp3d2z6gj0nsf632m8-python3.12-chromadb-0.5.11.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xwmqdi4ykpc4d3j0svsgi3c4206qrmwh-open-webui-0.3.32.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mpg24ab5z9iv9w2b0p4l2qrn9gv4mx3d-unit-open-webui.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9r0vsiqxxyqick0vryz1341ca2n17i9r-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fwqypclbv63bdbgrl66ddzhlzb86pdvv-etc.drv' failed to build
```
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.4, NixOS, 24.11 (Vicuna), 24.11.20241017.2a3888a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos, nixpkgs, unstable"`
 - nixpkgs: `/home/ate329/.nix-defexpr/channels/nixpkgs`
```
