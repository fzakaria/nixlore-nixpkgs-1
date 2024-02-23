From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kchat: init at 2.4.0
Date: Fri, 23 Feb 2024 21:50:12 +0000
Message-ID: <289983.rc1501208821@nixpkgs.nixlore.dev>
In-Reply-To: <289983.patch.597a204ef75a@nixpkgs.nixlore.dev>
References: <289983@nixpkgs.nixlore.dev> <289983.patch.597a204ef75a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289983#discussion_r1501208821
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kchat/package.nix b/pkgs/by-name/kc/kchat/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +appimageTools.wrapType2 rec {
> +  pname = "kchat";
> +  version = "2.4.0";
> +
> +  src = fetchurl {
> +    url = "https://download.storage5.infomaniak.com/${pname}/${pname}-desktop-${version}-linux-x86_64.AppImage";
> +    name = "${pname}-${version}.AppImage";

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
