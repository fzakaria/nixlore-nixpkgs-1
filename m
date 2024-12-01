From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soapyplutosdr: init at 0.2.2
Date: Sun, 01 Dec 2024 18:25:41 +0000
Message-ID: <322280.rc1864976164@nixpkgs.nixlore.dev>
In-Reply-To: <322280.patch.a2aa8955b5c3@nixpkgs.nixlore.dev>
References: <322280@nixpkgs.nixlore.dev> <322280.patch.a2aa8955b5c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322280#discussion_r1864976164
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soapyplutosdr/package.nix b/pkgs/by-name/so/soapyplutosdr/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeBuildInputs = [ cmake pkg-config ];
> +  buildInputs = [
> +    libad9361
> +    libiio
> +    libusb1
> +    soapysdr
> +  ]
> +  ++ lib.optionals stdenv.isDarwin [

```suggestion
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
```
Though I think you can omit the first two lines below.
