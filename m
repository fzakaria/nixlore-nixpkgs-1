From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lm4flash: init at 0.1.3
Date: Mon, 30 Dec 2024 13:12:31 +0000
Message-ID: <369386.rc1899535513@nixpkgs.nixlore.dev>
In-Reply-To: <369386.patch.a1210cfcaa12@nixpkgs.nixlore.dev>
References: <369386@nixpkgs.nixlore.dev> <369386.patch.a1210cfcaa12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369386#discussion_r1899535513
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lm4flash/package.nix b/pkgs/by-name/lm/lm4flash/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  stellaris-udev-rules = writeText "61.stellpad.rules" ''
> +    SUBSYSTEM=="usb", ATTRS{idVendor}=="1cbe", ATTRS{idProduct}=="00fd", MODE="0666"
> +  '';
> +in
> +stdenv.mkDerivation rec {
> +  pname = "lm4flash";
> +  inherit version;
> +  src = "${lm4tools}/lm4flash";

```suggestion
  src = ...;
  sourceRoot = "${src.name}/lm4flash";
```

it's usually better to specify `sourceRoot`, so you can set `src` more easily
