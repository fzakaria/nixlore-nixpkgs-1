From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: 2.55.0 -> 2.56.0
Date: Mon, 15 Jan 2024 19:37:54 +0000
Message-ID: <281183.c1892687930@nixpkgs.nixlore.dev>
In-Reply-To: <281183@nixpkgs.nixlore.dev>
References: <281183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281183#issuecomment-1892687930
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@katexochen have you noticed that on master currently 2.55.0 does not build anymore ?

It seems some runtime dependencies are missing for some azure-mgmt packages.

Notably msrest. I think that's one issue.

But it's not related to the failing tests.

EDIT :  Add logs of failure 

```bash
uccessfully built azure_mgmt_batch-17.0.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for azure_mgmt_batch-17.0.0-py3-none-any.whl
copying path '/nix/store/lbdpi5hcjdcjay2vcmvlkf67p8crlg54-python3.11-azure-mgmt-eventgrid-10.2.0b2' from 'https://cache.nixos.org'...
copying path '/nix/store/0n4i84rysa30yn9gbgm7icih8g1sqbzl-python3.11-azure-mgmt-dns-8.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ycpzr61d9983mpzax3dglqx84qdrfsc0-python3.11-azure-mgmt-eventhub-10.1.0' from 'https://cache.nixos.org'...
Finished executing setuptoolsBuildPhase
Running phase: installPhase
Executing pypaInstallPhase
  - msrest not installed
error: builder for '/nix/store/ayfdf7b6d93qp0sh807sm7flavvj95vc-python3.11-azure-mgmt-batch-17.0.0.drv' failed with exit code 1;
       last 25 log lines:
       > adding 'azure/mgmt/batch/models/_patch.py'
       > adding 'azure/mgmt/batch/operations/__init__.py'
       > adding 'azure/mgmt/batch/operations/_application_operations.py'
       > adding 'azure/mgmt/batch/operations/_application_package_operations.py'
       > adding 'azure/mgmt/batch/operations/_batch_account_operations.py'
       > adding 'azure/mgmt/batch/operations/_certificate_operations.py'
       > adding 'azure/mgmt/batch/operations/_location_operations.py'
       > adding 'azure/mgmt/batch/operations/_operations.py'
       > adding 'azure/mgmt/batch/operations/_patch.py'
       > adding 'azure/mgmt/batch/operations/_pool_operations.py'
       > adding 'azure/mgmt/batch/operations/_private_endpoint_connection_operations.py'
       > adding 'azure/mgmt/batch/operations/_private_link_resource_operations.py'
       > adding 'azure_mgmt_batch-17.0.0.dist-info/LICENSE'
       > adding 'azure_mgmt_batch-17.0.0.dist-info/METADATA'
       > adding 'azure_mgmt_batch-17.0.0.dist-info/WHEEL'
       > adding 'azure_mgmt_batch-17.0.0.dist-info/top_level.txt'
       > adding 'azure_mgmt_batch-17.0.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built azure_mgmt_batch-17.0.0-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for azure_mgmt_batch-17.0.0-py3-none-any.whl
       >   - msrest not installed
       For full logs, run 'nix log /nix/store/ayfdf7b6d93qp0sh807sm7flavvj95vc-python3.11-azure-mgmt-batch-17.0.0.drv'.
error: 1 dependencies of derivation '/nix/store/fq89ayyxdwlp3v9hii1pa9dbb0gs26a4-python3.11-azure-cli-2.55.0.drv' failed to build
```
