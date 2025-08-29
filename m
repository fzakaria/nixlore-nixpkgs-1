From: "bornav" <bornav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Fri, 29 Aug 2025 13:11:16 +0000
Message-ID: <288037.c3236995954@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-3236995954
X-GitHub-Login: bornav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If by legacy cdi approach you mean adding the 
```
[plugins."io.containerd.grpc.v1.cri".containerd.runtimes.nvidia]
  privileged_without_host_devices = false
  runtime_engine = ""
  runtime_root = ""
  runtime_type = "io.containerd.runc.v2"

[plugins."io.containerd.grpc.v1.cri".containerd.runtimes.nvidia.options]
  BinaryName = "/nix/store/hh662nsf67ihz64zd2fzy2ihqy7f963j-nvidia-container-toolkit-1.17.8-tools/bin/nvidia-container-runtime"
```
into the containerd etc file, then yes, i was not able to share make sharing gpu across multiple pods work otherwise except with spliting the gpu, but for consumer gpu spliting gpu even once is a dealbreaker
