From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packetry: init at 0.4.0
Date: Fri, 08 Nov 2024 19:17:08 +0000
Message-ID: <351392.rc1834929769@nixpkgs.nixlore.dev>
In-Reply-To: <351392.rc1834574096@nixpkgs.nixlore.dev>
References: <351392@nixpkgs.nixlore.dev> <351392.rc1834574096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351392#discussion_r1834929769
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  buildInputs =
> +    [
> +      gtk4
> +      pango
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk_11_0.frameworks.AppKit
> +    ];

> We don't need to declare specific frameworks anymore.

Thanks, I updated this.

> Does it actually need apple-sdk_11 or can it build with lower SDK?

It actually needs 10.14+ (due to [dark-light](https://github.com/greatscottgadgets/packetry/blob/v0.4.0/Cargo.toml#L55)'s dependency on [NSAppearanceName*DarkAqua](https://developer.apple.com/documentation/appkit/nsappearancenameaccessibilityhighcontrastdarkaqua?language=objc)), but apple-sdk_10_14 is not available for aarch64-darwin, so I wasn't sure if I should add a condition here like [it's done in qt](https://github.com/carlossless/nixpkgs/blob/d051f421fb8f21dc591656a417a508afbf92bd5a/pkgs/development/libraries/qt-5/modules/qtbase.nix#L44) and left it like this.
