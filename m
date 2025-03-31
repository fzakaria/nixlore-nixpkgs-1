From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-driver: use upstream chromium build
Date: Mon, 31 Mar 2025 12:43:53 +0000
Message-ID: <383876.rc2020976941@nixpkgs.nixlore.dev>
In-Reply-To: <383876.patch.18f34890d2ed@nixpkgs.nixlore.dev>
References: <383876@nixpkgs.nixlore.dev> <383876.patch.18f34890d2ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383876#discussion_r2020976941
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/chromium.nix b/pkgs/development/web/playwright/chromium.nix
> @@ -8,27 +8,102 @@
> [...]
> +    appendRunpaths = lib.makeLibraryPath [
> +      libGL
> +      vulkan-loader
> +      pciutils
> +    ];
> +
> +    postFixup = ''
> +      # replace bundled vulkan-loader

Very nice! nit: I think it's rather obvious what it does, the comment should aim to explain why it does so
