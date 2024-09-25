From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainfrog: init at 0.2.4
Date: Wed, 25 Sep 2024 11:43:04 +0000
Message-ID: <342487.rc1775073111@nixpkgs.nixlore.dev>
In-Reply-To: <342487.patch.9dedab31c0ea@nixpkgs.nixlore.dev>
References: <342487@nixpkgs.nixlore.dev> <342487.patch.9dedab31c0ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342487#discussion_r1775073111
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainfrog/package.nix b/pkgs/by-name/ra/rainfrog/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-3B56081ZiQPVFAheea2c7h2hQyruWI/q2crb4temVZc=";
> +  };
> +
> +  cargoHash = "sha256-rO9tSgtO9q1ad0lzD8aINZhDupR5Q27ZPZPX/S7BM+I=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.SystemConfiguration
> +  ];

Build successfully with the addition of these two frameworks.
```suggestion
  buildInputs = lib.optionals stdenv.isDarwin (
    with darwin.apple_sdk.frameworks;
    [
      SystemConfiguration
      CoreGraphics
      AppKit
    ]
  );
```
