From: "bglgwyng" <bglgwyng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Mon, 02 Feb 2026 13:55:20 +0000
Message-ID: <288037.c3835275473@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-3835275473
X-GitHub-Login: bglgwyng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me.
```nix
{
  services.k3s.containerdConfigTemplate = ''
    {{ template "base" . }}
  
    [plugins."io.containerd.grpc.v1.cri".containerd.runtimes.nvidia]
      privileged_without_host_devices = false
      runtime_engine = ""
      runtime_root = ""
      runtime_type = "io.containerd.runc.v2"
  
    [plugins."io.containerd.grpc.v1.cri".containerd.runtimes.nvidia.options]
      BinaryName = "${pkgs.nvidia-container-toolkit.tools}/bin/nvidia-container-runtime.cdi"
  '';
}
```
