From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Thu, 16 Jan 2025 14:11:27 +0000
Message-ID: <361155.rc1918625228@nixpkgs.nixlore.dev>
In-Reply-To: <361155.patch.2697e255c4c3@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev> <361155.patch.2697e255c4c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#discussion_r1918625228
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comictagger/package.nix b/pkgs/by-name/co/comictagger/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    text2digits
> +    thefuzz
> +    typing-extensions
> +    unrar2-cffi # drop this when updating ComicTagger to version 1.6.0
> +    wordninja
> +  ];
> +
> +  buildInputs = lib.optionals stdenvNoCC.isLinux [ qt5.qtwayland ];

```suggestion
  buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [ qt5.qtwayland ];
```
