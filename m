From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-v2v: init at 2.6.0
Date: Sat, 19 Oct 2024 14:27:44 +0000
Message-ID: <346205.rc1807359864@nixpkgs.nixlore.dev>
In-Reply-To: <346205.patch.a3ab6a103f4c@nixpkgs.nixlore.dev>
References: <346205@nixpkgs.nixlore.dev> <346205.patch.a3ab6a103f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346205#discussion_r1807359864
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virt-v2v/package.nix b/pkgs/by-name/vi/virt-v2v/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://download.libguestfs.org/virt-v2v/${lib.versions.majorMinor finalAttrs.version}-stable/virt-v2v-${finalAttrs.version}.tar.gz";
> +    sha256 = "sha256-W7t/n1QO9UebyH85abtnSY5i7kH/6h8JIAlFQoD1vkU=";
> +  };
> +
> +  prePatch = ''
> +    patchShebangs .

Nit: prefer to patch shebangs in postPatch over prePatch, so that `patches` can apply cleanly to the pristine source. (I know it's unlikely to be an issue in practice.)

Data point:

```
$ git grep -B1 patchShebangs | grep prePatch | wc -l
27
$ git grep -B1 patchShebangs | grep postPatch | wc -l
592
```
