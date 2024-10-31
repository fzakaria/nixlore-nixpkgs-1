From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ftx-prog: init at 0.4
Date: Thu, 31 Oct 2024 09:57:22 +0000
Message-ID: <315229.rc1824181735@nixpkgs.nixlore.dev>
In-Reply-To: <315229.patch.90069952aca7@nixpkgs.nixlore.dev>
References: <315229@nixpkgs.nixlore.dev> <315229.patch.90069952aca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315229#discussion_r1824181735
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ft/ftx-prog/package.nix b/pkgs/by-name/ft/ftx-prog/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libftdi libusb1 ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv ftx_prog $out/bin

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    mv ftx_prog $out/bin
    runHook postInstall
```
