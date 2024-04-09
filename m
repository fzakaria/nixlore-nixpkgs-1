From: "pogopaule" <pogopaule@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Tue, 09 Apr 2024 08:00:18 +0000
Message-ID: <276695.c2044381673@nixpkgs.nixlore.dev>
In-Reply-To: <276695@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#issuecomment-2044381673
X-GitHub-Login: pogopaule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if I should open a new issue or comment here.
Using nixpkgs-master with devenv.sh on a Mac I now get this error for azure-cli
```
error: builder for '/nix/store/386r8a40slb8iyk31q2qikmdaav3wn5j-python3.11-azure-cli-2.58.0.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 940, in exec_module
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "/nix/store/zh5ma5wa7j1vjcln9glpy8as6rplqzi5-python3.11-azure-multiapi-storage-1.2.0/lib/python3.11/site-packages/azure/multiapi/storagev2/blob/__init__.py", line 1, in <module>
       >     __import__('pkg_resources').declare_namespace(__name__)
       >     ^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > ModuleNotFoundError: No module named 'pkg_resources'
       > To check existing issues, please visit: https://github.com/Azure/azure-cli/issues
       For full logs, run 'nix log /nix/store/386r8a40slb8iyk31q2qikmdaav3wn5j-python3.11-azure-cli-2.58.0.drv'.
error: 1 dependencies of derivation '/nix/store/n796k39ds5v45nwc1ramcs7v8hipyjsq-devenv-profile.drv' failed to build
error:
       error: 1 dependencies of derivation '/nix/store/n1n60rpf10dk7p9l4a9x8jyrmvz51qm1-devenv-shell-env.drv' failed to build

✖ Command produced the following output:


Error:   × Command `/nix/store/ydplld92imis3hlpcrxbfj2nnds6zg3f-nix-devenv-2.21.0pre20240315_c5bbf14/bin/nix --show-trace --extra-experimental-features nix-command --extra-experimental-features flakes --option warn-dirty false --option eval-cache false --keep-going --max-jobs 4 print-dev-env --profile /Users/xxxx/dev/xxxxxxx/.devenv/gc/shell` failed with with exit
  │ code 1

direnv: loading the environment failed
direnv: error exit status 1


```
