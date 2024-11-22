From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.yt6801: init at 1.0.29
Date: Fri, 22 Nov 2024 09:31:08 +0000
Message-ID: <349513.rc1853607034@nixpkgs.nixlore.dev>
In-Reply-To: <349513.patch.89f4126ef6c6@nixpkgs.nixlore.dev>
References: <349513@nixpkgs.nixlore.dev> <349513.patch.89f4126ef6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349513#discussion_r1853607034
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/yt6801/default.nix b/pkgs/os-specific/linux/yt6801/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "yt6801";
> +
> +  version = "1.0.29";
> +  src = fetchzip {
> +    stripRoot = false;
> +    url = "https://www.motor-comm.com/Public/Uploads/uploadfile/files/20240812/yt6801-linux-driver-${version}.zip";
> +    sha256 = "sha256-oz6CeOUN6QWKXxe3WUZljhGDTFArsknjzBuQ4IchGeU=";

Also: are you sure that the date in the download link is the same for all versions? If not then it should be its own updatable variable
```suggestion
    url = "https://www.motor-comm.com/Public/Uploads/uploadfile/files/20240812/yt6801-linux-driver-${finalAttrs.version}.zip";
    hash = "sha256-oz6CeOUN6QWKXxe3WUZljhGDTFArsknjzBuQ4IchGeU=";
    stripRoot = false;
```
