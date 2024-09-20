From: "ingfors" <ingfors@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.nvidia.forceFullCompositionPipeline disables second monitor
Date: Fri, 20 Sep 2024 22:37:22 +0000
Message-ID: <261112.c2364716328@nixpkgs.nixlore.dev>
In-Reply-To: <261112@nixpkgs.nixlore.dev>
References: <261112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261112#issuecomment-2364716328
X-GitHub-Login: ingfors
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current workaround is to configure FullCompositionPipeline using the services.xserver.screenSection option. For my two monitor setup I configure ForceFullCompositionPipeline individually on each monitor.

`services.xserver.screenSection = ''Option "metamodes" "nvidia-auto-select {ForceFullCompositionPipeline=On}, nvidia-auto-select {ForceFullCompositionPipeline=On}"'';`
