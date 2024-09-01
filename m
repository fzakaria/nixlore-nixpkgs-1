From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdmapsharing: fix cross compilation
Date: Sun, 01 Sep 2024 13:56:20 +0000
Message-ID: <337308.rc1740110715@nixpkgs.nixlore.dev>
In-Reply-To: <337308.patch.a9eed7fb4990@nixpkgs.nixlore.dev>
References: <337308@nixpkgs.nixlore.dev> <337308.patch.a9eed7fb4990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337308#discussion_r1740110715
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdmapsharing/default.nix b/pkgs/development/libraries/libdmapsharing/default.nix
> @@ -1,69 +1,93 @@
> [...]
> +  configureFlags =
> +    [
> +      # Tests require mDNS server.
> +      "--disable-tests"
> +    ]
> +    ++ lib.optionals withGtkDoc [
> +      "--enable-gtk-doc"
> +    ];

```suggestion
  configureFlags = [
    (lib.enableFeature false "tests") # Tests require mDNS server
    (lib.enableFeature withGtkDoc "gtk-doc")
  ];
```
