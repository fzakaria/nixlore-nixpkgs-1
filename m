From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: fix transitive dependencies
Date: Wed, 17 Jan 2024 22:10:40 +0000
Message-ID: <281213.c1897064404@nixpkgs.nixlore.dev>
In-Reply-To: <281213@nixpkgs.nixlore.dev>
References: <281213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281213#issuecomment-1897064404
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did more testing.

- `msrestazure` is indeed needed or it will cause failure during the build :
```
error: builder for '/nix/store/v5qq4qbqislfl7d05gzkrdjvnj2saqbp-python3.11-azure-mgmt-kusto-0.3.0.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 940, in exec_module
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "/nix/store/b9srnzghb7pkyhwdl63azzynnc40gqhk-python3.11-azure-mgmt-kusto-0.3.0/lib/python3.11/site-packages/azure/mgmt/kusto/__init__.py", line 12, in <module>
       >     from .kusto_management_client import KustoManagementClient
       >   File "/nix/store/b9srnzghb7pkyhwdl63azzynnc40gqhk-python3.11-azure-mgmt-kusto-0.3.0/lib/python3.11/site-packages/azure/mgmt/kusto/kusto_management_client.py", line 14, in <module>
       >     from msrestazure import AzureConfiguration
       > ModuleNotFoundError: No module named 'msrestazure'
       For full logs, run 'nix log /nix/store/v5qq4qbqislfl7d05gzkrdjvnj2saqbp-python3.11-azure-mgmt-kusto-0.3.0.drv'.
error (ignored): error: cannot unlink '/tmp/nix-build-python3.11-azure-mgmt-recoveryservicesbackup-7.0.0.drv-0': Directory not empty
error: 1 dependencies of derivation '/nix/store/y62542bk42a9pkbdc30wxp66mm2wdiql-python3.11-azure-cli-2.55.0.drv' failed to build
```
- `azure-mgmt-nspkg` seems to not be needed, build and self-test of the CLI passes fine. So I wonder why it was put in the first place hmm.
