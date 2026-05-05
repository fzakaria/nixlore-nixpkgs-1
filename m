From: "lucashc" <lucashc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Tue, 05 May 2026 13:36:58 +0000
Message-ID: <288037.c4379779451@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-4379779451
X-GitHub-Login: lucashc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, I was also struggling with this issue. In the end, what worked for me was this:

* Use what @bglgwyng suggested above and then combine it with the official [NVIDIA/k8s-device-plugin](https://github.com/NVIDIA/k8s-device-plugin). 

* To avoid `hardware.nvidia-container-toolkit.enable = true;` creating CDI GPU identifiers that are not compatible with the official device plugin, we can set: `hardware.nvidia-container-toolkit.extraArgs = [ "--device-name-strategy=uuid" ];`

With this there is no need to use the `generic-cdi-plugin`
