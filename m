From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Sun, 20 Jul 2025 21:03:03 +0000
Message-ID: <412324.c3094793255@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3094793255
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @Anseryde

> When running distrobox with podman backend, after having enabled nvidia container toolkit and sudo nvidia-ctk cdi generate --output=/etc/cdi/nvidia.yaml

This in your initial description is not expected to work. The output that `nvidia-ctk cdi generate` generates is not NixOS friendly, that JSON needs to be massaged afterwards.

This is why you have to enable [`hardware.nvidia-container-toolkit.enable`](https://search.nixos.org/options?channel=25.05&show=hardware.nvidia-container-toolkit.enable&from=0&size=50&sort=relevance&type=packages&query=nvidia-container-toolkit.enable) instead. This option will take care creating a systemd unit (`nvidia-container-toolkit-cdi-generator.service`) that calls to `nvidia-ctk cdi generate` and will massage the JSON, placing it into `/var/run/cdi/nvidia-container-toolkit.json`.

Once you do this, things are expected to work. If you are facing some issue, please report what is the command you are trying to run and what error or unexpected behavior you have. Check that podman or docker is using `/var/run/cdi/nvidia-container-toolkit.json` and not other file that you might have generated (e.g. `/etc/cdi/nvidia.yaml`)

My system is headless so I can try to reproduce to the extent possible.
