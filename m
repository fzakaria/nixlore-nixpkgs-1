From: "nitinkmr333" <nitinkmr333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Sun, 01 Jun 2025 20:16:46 +0000
Message-ID: <412324.c2927824542@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-2927824542
X-GitHub-Login: nitinkmr333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having same issue on NixOS stable 25.05. If I try to create distrobox container with nvidia support, I get nvidia container toolkit oci runtime error-
```
❯ distrobox create --name debian --additional-flags "--device=nvidia.com/gpu=all" --image debian:12 --init --additional-packages "systemd libpam-systemd pipewire-audio-client-libraries"
❯ distrobox enter debian
Error: OCI runtime error: unable to start container "46aa348b30d78d5fc84182c90380fd7f5df6bb352d8eb514e0d79bcd1de7853f": crun: error executing hook `/nix/store/01a3h4vvbg4c9y9xm140ldm3hjfd99py-nvidia-container-toolkit-1.17.6-tools/bin/nvidia-cdi-hook` (exit code: 1)
{"msg":"error executing hook `/nix/store/01a3h4vvbg4c9y9xm140ldm3hjfd99py-nvidia-container-toolkit-1.17.6-tools/bin/nvidia-cdi-hook` (exit code: 1)","level":"error","time":"2025-06-01T20:10:00.826010Z"}
```

I also have rtx 4060 laptop gpu.
