From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olvid: init at 1.5.0
Date: Tue, 05 Mar 2024 15:04:43 +0000
Message-ID: <293350.rc1512985306@nixpkgs.nixlore.dev>
In-Reply-To: <293350.patch.bfd8cef28281@nixpkgs.nixlore.dev>
References: <293350@nixpkgs.nixlore.dev> <293350.patch.bfd8cef28281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293350#discussion_r1512985306
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olvid/package.nix b/pkgs/by-name/ol/olvid/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  pname = "olvid";
> +  version = "1.5.0";
> +
> +  dontUnpack = true;
> +  dontWrapGApps = true;
> +
> +  src = fetchurl {
> +    url = "https://static.olvid.io/linux/${pname}-${version}.tar.gz";

Please don't use `pname` here.

Using `pname` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
