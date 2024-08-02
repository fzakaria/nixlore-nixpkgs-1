From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Fri, 02 Aug 2024 10:10:44 +0000
Message-ID: <328247.c2265037727@nixpkgs.nixlore.dev>
In-Reply-To: <328247@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#issuecomment-2265037727
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/gbybviwmmrqqszjdcwwyfvck1nx4nca3-model-test.drv' failed with exit code 1;
       last 10 log lines:
       > torch._dynamo.exc.BackendCompilerFailed: backend='inductor' raised:
       > ImportError: cannot import name 'get_cuda_version_key' from 'triton.common.backend' (/nix/store/kmkap7730rvf4www1x3bhpfp1nsq06m1-python3-3.11.9-env/lib/python3.11/site-packages/trit
on/common/backend.py)
       >
       > Set TORCH_LOGS="+dynamo" and TORCHDYNAMO_VERBOSE=1 for more information
       >
       >
       > You can suppress this exception and fall back to eager by setting:
       >     import torch._dynamo
       >     torch._dynamo.config.suppress_errors = True
       >
       For full logs, run 'nix log /nix/store/gbybviwmmrqqszjdcwwyfvck1nx4nca3-model-test.drv'.
error: 1 dependencies of derivation '/nix/store/p1lj78xqb1429kzhq05msm7yhk0q0py2-model-0.drv' failed to build
```

When using torch.compile I'm receiving this error.
