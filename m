From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Thu, 18 Sep 2025 22:00:37 +0000
Message-ID: <355116.rc2361280251@nixpkgs.nixlore.dev>
In-Reply-To: <355116.patch.1338049e989e@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev> <355116.patch.1338049e989e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#discussion_r2361280251
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slicer3d/package.nix b/pkgs/by-name/sl/slicer3d/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  nspr,
> +  hwloc,
> +  fetchurl,
> +}:
> +
> +let
> +  pname = "Slicer3D";
> +  version = "5.6.2";

The latest stable release is now `5.8.1`. I also tried a recent pre-release build to check if the need for `hwloc_old` override subsided, but still no as of writing.

```nix
  version = "5.9.0";
...
  src = fetchzip {
    name = "Slicer-${version}-linux-amd64.tar.gz";
    url = "https://download.slicer.org/bitstream/68cb96fe903cebf926bad01b";
    hash = "sha256-hNHfSs2v75rofnlyGslHmpJYXMRglQfE7I2y8+mTyfM=";
    extension = "tar.gz";
  };
```
