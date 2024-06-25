From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Tue, 25 Jun 2024 12:33:08 +0000
Message-ID: <322400.c2188813864@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2188813864
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried `podman` as workaround, got a different error:
```
podman run --runtime nvidia --rm --gpus all docker.io/nvidia/vulkan:1.3-470 vulkaninfo
WARN[0000] Using cgroups-v1 which is deprecated in favor of cgroups-v2 with Podman v5 and will be removed in a future version. Set environment variable `PODMAN_IGNORE_CGROUPSV1_WARNING` to hide this warning. 
Error: nvidia: time="2024-06-25T14:32:14+02:00" level=error msg="runc create failed: unable to start container process: error during container init: error mounting \"/nix/store/2vh0agm3gq8nqp9ql2wsg2kbj7nsihp7-nvidia-x11-470.239.06-6.6.32-bin/bin/nvidia-powerd\" to rootfs at \"/usr/bin/nvidia-powerd\": stat /nix/store/2vh0agm3gq8nqp9ql2wsg2kbj7nsihp7-nvidia-x11-470.239.06-6.6.32-bin/bin/nvidia-powerd: no such file or directory": OCI runtime attempted to invoke a command that was not found
```

Also for completenes:
```
  virtualisation.docker.enable = true;
  virtualisation.docker.enableNvidia = true;
  virtualisation.podman.enable = true;
  virtualisation.podman.enableNvidia = true;
  systemd.enableUnifiedCgroupHierarchy = false;
  hardware.nvidia-container-toolkit.enable = true;
```
