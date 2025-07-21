From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Mon, 21 Jul 2025 06:16:58 +0000
Message-ID: <412324.c3095357249@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3095357249
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ereslibre I am indeed using hardware.nvidia-container-toolkit.enable with the setup you recommend, and it outputs the following after running commands "distrobox create -n mayatest -i quay.io/toolbx-images/rockylinux-toolbox:9 --additional-flags "--device nvidia.com/gpu=all" --init" & "distrobox enter mayatest":

`Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running createContainer hook #0: exit status 1, stdout: , stderr: time="2025-07-21T14:13:34+08:00" level=info msg="Symlinking /var/lib/docker/overlay2/e1c3307d35e28bc919447c9a5537fd24f075c5a8994875704efe11be832ec5c1/merged/nix/store/dkskqdbmc59yszxmnmndhi09dp7q3siq-nvidia-x11-575.64.03-6.15.7/lib/gbm/nvidia-drm_gbm.so to ../libnvidia-allocator.so.1"
time="2025-07-21T14:13:34+08:00" level=error msg="failed to create link [../libnvidia-allocator.so.1 /nix/store/dkskqdbmc59yszxmnmndhi09dp7q3siq-nvidia-x11-575.64.03-6.15.7/lib/gbm/nvidia-drm_gbm.so]: failed to create symlink: failed to remove existing file: remove /var/lib/docker/overlay2/e1c3307d35e28bc919447c9a5537fd24f075c5a8994875704efe11be832ec5c1/merged/nix/store/dkskqdbmc59yszxmnmndhi09dp7q3siq-nvidia-x11-575.64.03-6.15.7/lib/gbm/nvidia-drm_gbm.so: read-only file system": unknown
Error: failed to start containers: mayatest`

I am using the docker backend, rootful, and everything else is the same as in this issue.
