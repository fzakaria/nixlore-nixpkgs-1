From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium-next: init at 0.90.4
Date: Mon, 21 Oct 2024 14:50:08 +0000
Message-ID: <348144.rc1808977823@nixpkgs.nixlore.dev>
In-Reply-To: <348144.patch.d891e2f1d258@nixpkgs.nixlore.dev>
References: <348144@nixpkgs.nixlore.dev> <348144.patch.d891e2f1d258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348144#discussion_r1808977823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/trilium-next/default.nix b/pkgs/applications/office/trilium-next/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    version = version;
> +  };
> +  trilium-next-server = callPackage ./server.nix {
> +    metaCommon = metaCommon;
> +    version = version;
> +  };
> +
> +}

```suggestion
{ lib, callPackage }:

let
  metaCommon = with lib; {
    description = "Hierarchical note taking application with focus on building large personal knowledge bases";
    homepage = "https://github.com/TriliumNext/Notes";
    license = licenses.agpl3Plus;
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    maintainers = with maintainers; [ eliandoran ];
  };
  version = "0.90.4";
in
{
  trilium-next-desktop = callPackage ./desktop.nix {
    inherit metaCommon version;
  };

  trilium-next-server = callPackage ./server.nix {
    inherit metaCommon version;
  };
}
```
