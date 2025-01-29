From: "maxbol" <maxbol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow building vulkan-validation-layers on aarch64-darwin
Date: Wed, 29 Jan 2025 19:30:49 +0000
Message-ID: <342876.c2622655573@nixpkgs.nixlore.dev>
In-Reply-To: <342876@nixpkgs.nixlore.dev>
References: <342876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342876#issuecomment-2622655573
X-GitHub-Login: maxbol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this actually works just fine as long as you add the path to `explicit_layer.d` in `VK_LAYER_PATH`.

https://github.com/maxbol/vulkan-tutorial-c/blob/31e244ca059e2c0a04fb82e3d6c61a7f0f69c68d/flake.nix#L48

Also as per @theoparis original post, you must set `allowUnsupportedSystem = true` in nixpkgs.config:

https://github.com/maxbol/vulkan-tutorial-c/blob/31e244ca059e2c0a04fb82e3d6c61a7f0f69c68d/flake.nix#L14-L17
