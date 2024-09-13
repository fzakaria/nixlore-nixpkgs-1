From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ios: 1.0.121 -> 1.0.143
Date: Fri, 13 Sep 2024 15:22:01 +0000
Message-ID: <341383.rc1759063202@nixpkgs.nixlore.dev>
In-Reply-To: <341383.patch.bd384e382f0b@nixpkgs.nixlore.dev>
References: <341383@nixpkgs.nixlore.dev> <341383.patch.bd384e382f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341383#discussion_r1759063202
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/go-ios/default.nix b/pkgs/tools/misc/go-ios/default.nix
> @@ -2,34 +2,51 @@
> [...]
> -  checkFlags = [
> -    "-tags=fast"
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    libusb1.dev

`.dev` is the default
```suggestion
    libusb1
```

https://github.com/NixOS/nixpkgs/blob/2f3eb1b69474e3884d04d43c543ca9a9c478429b/pkgs/stdenv/generic/make-derivation.nix#L307
