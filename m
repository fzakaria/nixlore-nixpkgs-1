From: "dcdq" <dcdq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Sat, 18 Oct 2025 12:34:01 +0000
Message-ID: <288037.c3418400738@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-3418400738
X-GitHub-Login: dcdq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems they are enumerated by bios (which implies you might not have stable pinning over time with bios updates/hw changes?). In other words, instead of requesting one gpu, you are requesting one gpu id 1 (nvidia.com/gpu-1: 1), or all of the gpus available on a node (nvidia.com/gpu-all: 1), which I'm assuming means you need an additional tagging strategy for your nodes to further segment your deployments if you are going to run several models on several machines. At least this is how I understand it so far.

If I have two machines with two sets of different gpus, where one machine parallelizes all gpus with vllm to serve a big model and another serves two endpoints of small models running off a single gpu each for load balanced high throughput, I would want to request nvidia.com/gpu-all: 1 (as well as some other tag like `gpu=reasoning` that I would mark the former node with) and separately nvidia.com/gpu-0: 1 in one pod and nvidia.com/gpu-1: 1 in another destined for the latter node (say, `gpu=routing`). Coming completely out of the left field but scouring everything I could to try feeling less stupid, and doing a bit of a rubberducky here so please correct me if I'm wrong and it'll probably save more than just me < 3

It seemingly clicked a bit after I saw this on my machine with 2x 3090s where I suppose one becomes `gpu-0`, the other `gpu-1`, and together `gpu-all`. So I read it as `gpu-<id>: boolean`, or `gpu-<[all ids]>: boolean`:
```
cat /var/run/cdi/nvidia-container-toolkit.json
{
  "cdiVersion": "0.5.0",
  "kind": "nvidia.com/gpu",
  "devices": [
    {
      "name": "0",
      "containerEdits": {
        "deviceNodes": [
          {
            "path": "/dev/nvidia0"
          },
          {
            "path": "/dev/dri/card1"
          },
          {
            "path": "/dev/dri/renderD128"
          }
        ],
        "hooks": [
          {
            "hookName": "createContainer",
            "path": "/nix/store/knmfyiaiyg5z3f0cbc599lsdvm9igqan-nvidia-container-toolkit-1.17.8-tools/bin/nvidia-cdi-hook",
            "args": [
              "nvidia-cdi-hook",
              "chmod",
              "--mode",
              "755",
              "--path",
              "/dev/dri"
            ],
            "env": [
              "NVIDIA_CTK_DEBUG=false"
            ]
          }
        ]
      }
    },
    {
      "name": "1",
      "containerEdits": {
        "deviceNodes": [
          {
            "path": "/dev/nvidia1"
          },
          {
            "path": "/dev/dri/card2"
          },
          {
            "path": "/dev/dri/renderD129"
          }
        ],
        "hooks": [
          {
            "hookName": "createContainer",
            "path": "/nix/store/knmfyiaiyg5z3f0cbc599lsdvm9igqan-nvidia-container-toolkit-1.17.8-tools/bin/nvidia-cdi-hook",
            "args": [
              "nvidia-cdi-hook",
              "chmod",
              "--mode",
              "755",
              "--path",
              "/dev/dri"
            ],
            "env": [
              "NVIDIA_CTK_DEBUG=false"
            ]
          }
        ]
      }
    },
    {
      "name": "all",
      "containerEdits": {
        "deviceNodes": [
          {
            "path": "/dev/nvidia0"
          },
          {
            "path": "/dev/nvidia1"
          },
          {
            "path": "/dev/dri/card1"
          },
          {
            "path": "/dev/dri/card2"
          },
          {
            "path": "/dev/dri/renderD128"
          },
          {
            "path": "/dev/dri/renderD129"
          }
        ],
        "hooks": [
          {
            "hookName": "createContainer",
            "path": "/nix/store/knmfyiaiyg5z3f0cbc599lsdvm9igqan-nvidia-container-toolkit-1.17.8-tools/bin/nvidia-cdi-hook",
            "args": [
              "nvidia-cdi-hook",
              "chmod",
              "--mode",
              "755",
              "--path",
              "/dev/dri"
            ],
            "env": [
              "NVIDIA_CTK_DEBUG=false"
            ]
          }
        ]
      }
    }
  ],
```
ps. it's been a long day and my eyes turned into yml but there it is anyway
