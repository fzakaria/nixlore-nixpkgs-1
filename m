From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Tue, 12 Dec 2023 03:13:27 +0000
Message-ID: <273641.rc1423355007@nixpkgs.nixlore.dev>
In-Reply-To: <273641.patch.4745b5edf3b7@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev> <273641.patch.4745b5edf3b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#discussion_r1423355007
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/simulide/default.nix b/pkgs/applications/science/electronics/simulide/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +let
> +  pname = "simulide";
> +  version = "0.4.15";
> +  release = "SR10";
> +
> +  src = fetchurl {
> +    url = "https://launchpad.net/${pname}/${version}/${version}-stable/+download/SimulIDE_${version}-${release}.AppImage";
> +    sha256 = "25f85f5262b39c8b25da042f11a0fd517c5d2750e81e538ac15992659ebea03c";

```suggestion
    hash = "sha256-JfhfUmKznIsl2gQvEaD9UXxdJ1DoHlOKwVmSZZ6+oDw=";
```
Please use the hash in SRI format by doing the following:
```
> nix hash to-sri --type sha256 25f85f5262b39c8b25da042f11a0fd517c5d2750e81e538ac15992659ebea03c
sha256-JfhfUmKznIsl2gQvEaD9UXxdJ1DoHlOKwVmSZZ6+oDw=
```
