From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packetry: init at 0.4.0
Date: Sat, 26 Oct 2024 12:07:40 +0000
Message-ID: <351392.rc1817840120@nixpkgs.nixlore.dev>
In-Reply-To: <351392.patch.d051f421fb8f@nixpkgs.nixlore.dev>
References: <351392@nixpkgs.nixlore.dev> <351392.patch.d051f421fb8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351392#discussion_r1817840120
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +      gtk4
> +      pango
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.AppKit
> +    ];
> +
> +  # Tests need a display to run

Not really tested but looking at `src/main.rs` it seems running with `--version` or `--test-cynthion` arguments might work without gui.

In light of `doCheck = false;` adding `versionCheckHook` or `testers.testVersion` would be great :)
