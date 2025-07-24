From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Thu, 24 Jul 2025 03:34:00 +0000
Message-ID: <412324.c3111841995@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3111841995
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ereslibre I think I'm running into a different issue, related to the oci runtime create error and the symlinking error, because running the exact command you provided with the LD_LIBRARY_PATH and testing a more recent image with archlinux:latest both still gave similar errors:
'distrobox create -n test -i archlinux:latest --additional-flags "--device nvidia.com/gpu=all" --init --additional-packages "systemd"
Image archlinux:latest not found.
Do you want to pull the image now? [Y/n]: Y
latest: Pulling from library/archlinux
2cfb54b300e0: Pull complete
027a79a0d410: Pull complete
Digest: sha256:7291088b2b8f143e29df31e80b254624c2a28d476a1820f88efcd8fb21e1360b
Status: Downloaded newer image for archlinux:latest
docker.io/library/archlinux:latest
Creating 'test' using image archlinux:latest     [ OK ]
Distrobox 'test' successfully created.
To enter, run:

distrobox enter test

Successfully copied 2.05kB to /tmp/test.os-release

~ took 17s
❯ distrobox enter test
Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running createContainer hook #0: exit status 1, stdout: , stderr: time="2025-07-24T11:31:22+08:00" level=info msg="Symlinking /var/lib/docker/overlay2/562c859f012ce99b1d48464f44526883bb768e8da2ff0ce777327c0e6c3220b7/merged/nix/store/dkskqdbmc59yszxmnmndhi09dp7q3siq-nvidia-x11-575.64.03-6.15.7/lib/gbm/nvidia-drm_gbm.so to ../libnvidia-allocator.so.1"
time="2025-07-24T11:31:22+08:00" level=error msg="failed to create link [../libnvidia-allocator.so.1 /nix/store/dkskqdbmc59yszxmnmndhi09dp7q3siq-nvidia-x11-575.64.03-6.15.7/lib/gbm/nvidia-drm_gbm.so]: failed to create symlink: failed to remove existing file: remove /var/lib/docker/overlay2/562c859f012ce99b1d48464f44526883bb768e8da2ff0ce777327c0e6c3220b7/merged/nix/store/dkskqdbmc59yszxmnmndhi09dp7q3siq-nvidia-x11-575.64.03-6.15.7/lib/gbm/nvidia-drm_gbm.so: read-only file system": unknown
Error: failed to start containers: test
'
and :
'distrobox create -n distrobox-test -i quay.io/toolbx-images/rockylinux-toolbox:9 --additional-flags "-e LD_LIBRARY_PATH=/lib64:/lib --device nvidia.com/gpu=all" --init
Creating 'distrobox-test' using image quay.io/toolbx-images/rockylinux-toolbox:9 [ OK ]
Distrobox 'distrobox-test' successfully created.
To enter, run:

distrobox enter distrobox-test

Successfully copied 2.56kB to /tmp/distrobox-test.os-release

~
❯ distrobox enter distrobox-test
Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running createContainer hook #0: exit status 1, stdout: , stderr: time="2025-07-24T11:28:29+08:00" level=info msg="Symlinking /var/lib/docker/overlay2/75695d2499de237d5833cf26b395fb2ce155057eec0d622df02ac615dabe9e9a/merged/nix/store/dkskqdbmc59yszxmnmndhi09dp7q3siq-nvidia-x11-575.64.03-6.15.7/lib/gbm/nvidia-drm_gbm.so to ../libnvidia-allocator.so.1"
time="2025-07-24T11:28:29+08:00" level=error msg="failed to create link [../libnvidia-allocator.so.1 /nix/store/dkskqdbmc59yszxmnmndhi09dp7q3siq-nvidia-x11-575.64.03-6.15.7/lib/gbm/nvidia-drm_gbm.so]: failed to create symlink: failed to remove existing file: remove /var/lib/docker/overlay2/75695d2499de237d5833cf26b395fb2ce155057eec0d622df02ac615dabe9e9a/merged/nix/store/dkskqdbmc59yszxmnmndhi09dp7q3siq-nvidia-x11-575.64.03-6.15.7/lib/gbm/nvidia-drm_gbm.so: read-only file system": unknown
Error: failed to start containers: distrobox-test'
