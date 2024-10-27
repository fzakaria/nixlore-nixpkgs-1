From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packetry: init at 0.4.0
Date: Sun, 27 Oct 2024 10:47:20 +0000
Message-ID: <351392.rc1818059470@nixpkgs.nixlore.dev>
In-Reply-To: <351392.patch.d051f421fb8f@nixpkgs.nixlore.dev>
References: <351392@nixpkgs.nixlore.dev> <351392.patch.d051f421fb8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351392#discussion_r1818059470
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.AppKit
> +    ];
> +
> +  # Tests need a display to run
> +  doCheck = false;
> +

```suggestion

  postInstall = lib.optionalString (!hostPlatform.isWindows) ''
    rm $out/bin/packetry-cli
  '';
```

`packetry-cli` is only needed on windows atm: https://github.com/greatscottgadgets/packetry/pull/154
So we could remove it. Not tested.

The check for `windows` is not needed so long as `meta.platforms` doesn't include it but better be safe than sorry?
Upstream builds for windows but I can't test it so I will not suggest adding it to `meta.platforms`.
