From: "RAVENz46" <RAVENz46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsers: init at 0.5.8
Date: Tue, 03 Sep 2024 10:31:09 +0000
Message-ID: <338358.rc1741824909@nixpkgs.nixlore.dev>
In-Reply-To: <338358.rc1741739357@nixpkgs.nixlore.dev>
References: <338358@nixpkgs.nixlore.dev> <338358.rc1741739357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338358#discussion_r1741824909
X-GitHub-Login: RAVENz46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/browsers/package.nix b/pkgs/by-name/br/browsers/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      darwin.apple_sdk.frameworks.AppKit
> +      darwin.apple_sdk.frameworks.CoreGraphics
> +      darwin.apple_sdk.frameworks.CoreText
> +      darwin.apple_sdk.frameworks.Foundation
> +    ];
> +
> +  postInstall = ''
> +    install -m 444 \

Except `cp -r resources $out`, this section is linux specific.
I believe it does not effect but I can't confirm so I remove darwin support.
