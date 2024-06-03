From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerjython: init at 2.39
Date: Mon, 03 Jun 2024 18:23:35 +0000
Message-ID: <316431.rc1624877962@nixpkgs.nixlore.dev>
In-Reply-To: <316431.patch.79fea538ea51@nixpkgs.nixlore.dev>
References: <316431@nixpkgs.nixlore.dev> <316431.patch.79fea538ea51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431#discussion_r1624877962
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigerjython/package.nix b/pkgs/by-name/ti/tigerjython/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "tigerjython";
> +  version = "2.39";
> +
> +  src = fetchurl {
> +    url = "https://tigerjython.ch/user/pages/download/TigerJython.tar.gz";
> +    hash = "sha256-rfksd3faLHaXS79PvbQEYLdVaO5/6/4Ytp23amya5zI=";
> +  };

Hey, thanks for taking your time to contribute!

I don't think a package having an unstable download link would be accepted inside nixpkgs. Once the website updates to a later version of the package, that will be fetched instead, leading to some hash mismatch errors.
If there is a way to download specific versions, then great, please do that. Otherwise, I don't know what can be done.
