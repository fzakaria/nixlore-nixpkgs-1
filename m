From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cables: init at 0.3.2
Date: Mon, 30 Sep 2024 21:16:45 +0000
Message-ID: <345452.rc1781743459@nixpkgs.nixlore.dev>
In-Reply-To: <345452.patch.927c06e0aa52@nixpkgs.nixlore.dev>
References: <345452@nixpkgs.nixlore.dev> <345452.patch.927c06e0aa52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345452#discussion_r1781743459
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cables/package.nix b/pkgs/by-name/ca/cables/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = pkgs.fetchurl {
> +    url = "https://github.com/cables-gl/cables_electron/releases/download/v0.3.2/cables-0.3.2-linux-x64.AppImage";
> +    sha256 = "sha256-D5Bgg5D03FPQF2HKow4yehcqToo4dpPudBg0W4UnqFs=";
> +  };
> +
> +  appimageContents = pkgs.appimageTools.extract {

Try to avoid referencing `pkgs` directly. It makes it harder to call `.override` on the package. The dots should be superfluous.

```suggestion
{ 
  lib,
  fetchurl,
  appimageTools
}:

let
  pname = "cables";
  version = "0.3.2";
  name = "${pname}-${version}";

  src = fetchurl {
    url = "https://github.com/cables-gl/cables_electron/releases/download/v0.3.2/cables-0.3.2-linux-x64.AppImage";
    sha256 = "sha256-D5Bgg5D03FPQF2HKow4yehcqToo4dpPudBg0W4UnqFs=";
  };

  appimageContents = appimageTools.extract {
```
