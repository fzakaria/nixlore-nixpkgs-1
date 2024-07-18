From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtultra: init at 1.5.5
Date: Thu, 18 Jul 2024 15:12:15 +0000
Message-ID: <325277.rc1683027195@nixpkgs.nixlore.dev>
In-Reply-To: <325277.patch.8ed68d766082@nixpkgs.nixlore.dev>
References: <325277@nixpkgs.nixlore.dev> <325277.patch.8ed68d766082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325277#discussion_r1683027195
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtultra/package.nix b/pkgs/by-name/gt/gtultra/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  buildInputs =
> +    [ SDL2 ]
> +    ++ lib.optional stdenv.isLinux alsa-lib
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      darwin.apple_sdk.frameworks.CoreAudio
> +      darwin.apple_sdk.frameworks.CoreFoundation
> +      darwin.apple_sdk.frameworks.CoreMIDI
> +    ];

I think `with` is appropriate here.

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [
      CoreAudio
      CoreFoundation
      CoreMIDI
    ]);
```
