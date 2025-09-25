From: "Run1e" <Run1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Thu, 25 Sep 2025 07:07:50 +0000
Message-ID: <288037.c3332480566@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-3332480566
X-GitHub-Login: Run1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is a consequence of this setup that you can't have multiple gpus in a cluster, each assigned to its own pod like this?
```yaml
  resources:
    limits:
      nvidia.com/gpu: 1
```
The above setup is how I'm doing it today with the NVIDIA gpu operator (not on NixOS). I'm not able to find any information about the `nvidia.com/gpu-all` resource, only `nvidia.com/gpu=all`, but not really in kubernetes contexts.
