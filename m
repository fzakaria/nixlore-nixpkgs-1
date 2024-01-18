From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python311Packages.{boto3,botocore}: 1.33.6 -> 1.34.21
Date: Thu, 18 Jan 2024 18:21:54 +0000
Message-ID: <281799.c1898992424@nixpkgs.nixlore.dev>
In-Reply-To: <281799@nixpkgs.nixlore.dev>
References: <281799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281799#issuecomment-1898992424
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff LGTM, reviewed upstream changes to `setup.py`. Only a build failure to take care of:
```
error: builder for '/nix/store/6rfyikc9dkd51sk3n76lgrsmwv2vkr8j-python3.11-boto3-1.34.21.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'boto3-1.33.6.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built boto3-1.33.6-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for boto3-1.33.6-py3-none-any.whl
       >   - botocore<1.34.0,>=1.33.6 not satisfied by version 1.34.21
       >   - s3transfer<0.9.0,>=0.8.2 not satisfied by version 0.10.0
       For full logs, run 'nix log /nix/store/6rfyikc9dkd51sk3n76lgrsmwv2vkr8j-python3.11-boto3-1.34.21.drv'.
```
