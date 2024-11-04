From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rio: fix darwin build by providing libutil
Date: Mon, 04 Nov 2024 18:24:46 +0000
Message-ID: <353597.rc1828194597@nixpkgs.nixlore.dev>
In-Reply-To: <353597.patch.982d526b78a7@nixpkgs.nixlore.dev>
References: <353597@nixpkgs.nixlore.dev> <353597.patch.982d526b78a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353597#discussion_r1828194597
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
> @@ -1,57 +1,65 @@
> [...]
> +    if stdenv.hostPlatform.isDarwin then
> +      [
> +        darwin.libobjc
> +        darwin.apple_sdk_11_0.frameworks.AppKit
> +        darwin.apple_sdk_11_0.frameworks.AVFoundation
> +        darwin.apple_sdk_11_0.frameworks.MetalKit
> +        darwin.apple_sdk_11_0.frameworks.Vision
> +      ]

Are these still needed?
