From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: CUDA fixes
Date: Mon, 15 Apr 2024 08:04:06 +0000
Message-ID: <304069.c2056047456@nixpkgs.nixlore.dev>
In-Reply-To: <304069@nixpkgs.nixlore.dev>
References: <304069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304069#issuecomment-2056047456
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
❯ nom build -I nixpkgs=flake:github:autrimpo/nixpkgs/python-onnxruntime-cuda -f '<nixpkgs>' python3Packages.onnxruntime --print-out-paths
Finished at 08:01:38 after 1s
/nix/store/sm9fnczvjzlanydicfm8x106x26w6k12-python3.11-onnxruntime-1.16.3
```
Nixpkgs config:
```nix
{
  cudaSupport = true;
  cudaCapabilities = [
    "7.0"
    "8.0"
    "8.6"
  ];
  cudaEnableForwardCompat = false;
  allowUnfreePredicate =
    p:
    builtins.all (
      license:
      builtins.elem license.shortName [
        "CUDA EULA"
        "cuDNN EULA"
      ]
    ) (p.meta.licenses or [ p.meta.license ]);
}
```
